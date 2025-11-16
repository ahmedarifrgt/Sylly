import 'dart:async';
import 'dart:convert';
import 'dart:io' as io;
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart' as path_provider;
import 'firebase_service.dart';
import '../models/student.dart';

/// A repository that uses Firestore when available, otherwise falls back
/// to an in-memory store with file persistence. This allows the app to work
/// without Firebase configured and preserves data across app restarts.
class StudentRepository {
  StudentRepository._private() {
    _streamController = StreamController<List<Student>>.broadcast(
      onListen: () {
        _streamController.sink.add(List.from(_inMemory));
      },
    );
  }
  static final StudentRepository instance = StudentRepository._private();

  final List<Student> _inMemory = [];
  late StreamController<List<Student>> _streamController;
  static const String _fileName = 'students.json';

  Future<String> get _filePath async {
    final dir = await path_provider.getApplicationDocumentsDirectory();
    return '${dir.path}/$_fileName';
  }

  Future<void> _loadFromFile() async {
    try {
      // Skip file operations on web
      if (kIsWeb) return;

      final path = await _filePath;
      final file = io.File(path);
      if (await file.exists()) {
        final contents = await file.readAsString();
        final List<dynamic> jsonList = jsonDecode(contents);
        _inMemory.clear();
        for (var item in jsonList) {
          _inMemory.add(Student.fromMap(item, item['id'] ?? ''));
        }
      }
    } catch (e) {
      print('Error loading students: $e');
    }
  }

  Future<void> _saveToFile() async {
    try {
      // Skip file operations on web
      if (kIsWeb) return;

      final path = await _filePath;
      final file = io.File(path);
      final jsonList = _inMemory.map((s) => s.toMap()).toList();
      await file.writeAsString(jsonEncode(jsonList));
    } catch (e) {
      print('Error saving students: $e');
    }
  }

  Future<List<Student>> getStudents() async {
    if (FirebaseService.isInitialized) {
      final snap = await FirebaseService.studentsRef().get();
      return snap.docs.map((d) => Student.fromMap(d.data(), d.id)).toList();
    }
    if (_inMemory.isEmpty) {
      await _loadFromFile();
    }
    return List.from(_inMemory);
  }

  Stream<List<Student>> watchStudents() {
    if (FirebaseService.isInitialized) {
      return FirebaseService.studentsRef().snapshots().map((snap) =>
          snap.docs.map((d) => Student.fromMap(d.data(), d.id)).toList());
    }
    // Emit current data first, then any future updates
    return Stream.multi((controller) {
      controller.add(List.from(_inMemory));
      _streamController.stream.listen(
        (data) => controller.add(data),
        onError: (e) => controller.addError(e),
        onDone: () => controller.close(),
      );
    });
  }

  Future<void> addStudent(Student s) async {
    if (FirebaseService.isInitialized) {
      await FirebaseService.studentsRef().add(s.toMap());
      return;
    }
    _inMemory.add(s);
    await _saveToFile();
    _streamController.sink.add(List.from(_inMemory));
  }

  Future<void> updateStudent(int index, Student s) async {
    if (FirebaseService.isInitialized) {
      // Firebase update logic would go here
      return;
    }
    if (index >= 0 && index < _inMemory.length) {
      _inMemory[index] = s;
      await _saveToFile();
      _streamController.sink.add(List.from(_inMemory));
    }
  }

  Future<void> deleteStudent(int index) async {
    if (FirebaseService.isInitialized) {
      // Firebase delete logic would go here
      return;
    }
    if (index >= 0 && index < _inMemory.length) {
      _inMemory.removeAt(index);
      await _saveToFile();
      _streamController.sink.add(List.from(_inMemory));
    }
  }

  /// Initialize the repository by loading persisted data
  Future<void> initialize() async {
    if (!FirebaseService.isInitialized) {
      await _loadFromFile();
      _streamController.sink.add(List.from(_inMemory));
    }
  }

  void dispose() {
    _streamController.close();
  }
}
