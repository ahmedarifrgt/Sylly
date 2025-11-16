import 'dart:async';
import 'dart:convert';
import 'dart:io' as io;
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart' as path_provider;
import 'firebase_service.dart';
import '../models/online_class.dart';

/// A repository that uses Firestore when available, otherwise falls back
/// to an in-memory store with file persistence. This allows the app to work
/// without Firebase configured and provides real-time updates to listeners.
class OnlineClassRepository {
  OnlineClassRepository._private() {
    _streamController = StreamController<List<OnlineClass>>.broadcast(
      onListen: () {
        _streamController.sink.add(List.from(_inMemory));
      },
    );
  }
  static final OnlineClassRepository instance =
      OnlineClassRepository._private();

  final List<OnlineClass> _inMemory = [];
  late StreamController<List<OnlineClass>> _streamController;
  static const String _fileName = 'online_classes.json';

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
          _inMemory.add(OnlineClass.fromMap(item, item['id'] ?? ''));
        }
      }
    } catch (e) {
      print('Error loading online classes: $e');
    }
  }

  Future<void> _saveToFile() async {
    try {
      // Skip file operations on web
      if (kIsWeb) return;

      final path = await _filePath;
      final file = io.File(path);
      final jsonList = _inMemory.map((c) => c.toMap()).toList();
      await file.writeAsString(jsonEncode(jsonList));
    } catch (e) {
      print('Error saving online classes: $e');
    }
  }

  Future<List<OnlineClass>> getOnlineClasses() async {
    if (FirebaseService.isInitialized) {
      final snap = await FirebaseService.onlineClassesRef().get();
      return snap.docs.map((d) => OnlineClass.fromMap(d.data(), d.id)).toList();
    }
    if (_inMemory.isEmpty) {
      await _loadFromFile();
    }
    return List.from(_inMemory);
  }

  Stream<List<OnlineClass>> watchOnlineClasses() {
    if (FirebaseService.isInitialized) {
      return FirebaseService.onlineClassesRef().snapshots().map((snap) =>
          snap.docs.map((d) => OnlineClass.fromMap(d.data(), d.id)).toList());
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

  Future<void> addOnlineClass(OnlineClass c) async {
    if (FirebaseService.isInitialized) {
      await FirebaseService.onlineClassesRef().add(c.toMap());
      return;
    }
    _inMemory.add(c);
    await _saveToFile();
    _streamController.sink.add(List.from(_inMemory));
  }

  Future<void> updateOnlineClass(int index, OnlineClass c) async {
    if (FirebaseService.isInitialized) {
      // Firebase update logic would go here
      return;
    }
    if (index >= 0 && index < _inMemory.length) {
      _inMemory[index] = c;
      await _saveToFile();
      _streamController.sink.add(List.from(_inMemory));
    }
  }

  Future<void> deleteOnlineClass(int index) async {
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
