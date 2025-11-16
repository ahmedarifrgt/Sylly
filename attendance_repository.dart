import 'dart:async';
import 'dart:convert';
import 'dart:io' as io;
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart' as path_provider;
import 'firebase_service.dart';
import '../models/attendance.dart';

/// A repository that uses Firestore when available, otherwise falls back
/// to an in-memory store with file persistence. This allows the app to work
/// without Firebase configured and provides real-time updates to listeners.
class AttendanceRepository {
  AttendanceRepository._private() {
    _streamController = StreamController<List<Attendance>>.broadcast(
      onListen: () {
        _streamController.sink.add(List.from(_inMemory));
      },
    );
  }
  static final AttendanceRepository instance = AttendanceRepository._private();

  final List<Attendance> _inMemory = [];
  late StreamController<List<Attendance>> _streamController;
  static const String _fileName = 'attendance.json';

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
          _inMemory.add(Attendance.fromMap(item, item['id'] ?? ''));
        }
      }
    } catch (e) {
      print('Error loading attendance: $e');
    }
  }

  Future<void> _saveToFile() async {
    try {
      // Skip file operations on web
      if (kIsWeb) return;

      final path = await _filePath;
      final file = io.File(path);
      final jsonList = _inMemory.map((a) => a.toMap()).toList();
      await file.writeAsString(jsonEncode(jsonList));
    } catch (e) {
      print('Error saving attendance: $e');
    }
  }

  Future<List<Attendance>> getAttendance() async {
    if (FirebaseService.isInitialized) {
      final snap = await FirebaseService.attendanceRef().get();
      return snap.docs.map((d) => Attendance.fromMap(d.data(), d.id)).toList();
    }
    if (_inMemory.isEmpty) {
      await _loadFromFile();
    }
    return List.from(_inMemory);
  }

  Stream<List<Attendance>> watchAttendance() {
    if (FirebaseService.isInitialized) {
      return FirebaseService.attendanceRef().snapshots().map((snap) =>
          snap.docs.map((d) => Attendance.fromMap(d.data(), d.id)).toList());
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

  Future<void> addAttendance(Attendance a) async {
    if (FirebaseService.isInitialized) {
      await FirebaseService.attendanceRef().add(a.toMap());
      return;
    }
    _inMemory.add(a);
    await _saveToFile();
    _streamController.sink.add(List.from(_inMemory));
  }

  Future<void> updateAttendance(int index, Attendance a) async {
    if (FirebaseService.isInitialized) {
      // Firebase update logic would go here
      return;
    }
    if (index >= 0 && index < _inMemory.length) {
      _inMemory[index] = a;
      await _saveToFile();
      _streamController.sink.add(List.from(_inMemory));
    }
  }

  Future<void> deleteAttendance(int index) async {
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
