import 'dart:async';
import 'dart:convert';
import 'dart:io' as io;
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart' as path_provider;
import 'package:file_picker/file_picker.dart';
import 'firebase_service.dart';
import '../models/book.dart';

/// A simple repository that uses Firestore when available, otherwise falls back
/// to an in-memory store with file persistence. This allows the app to work
/// without Firebase configured and provides real-time updates to listeners.
class BookRepository {
  BookRepository._private() {
    _streamController = StreamController<List<Book>>.broadcast(
      onListen: () {
        _streamController.sink.add(List.from(_inMemory));
      },
    );
  }
  static final BookRepository instance = BookRepository._private();

  final List<Book> _inMemory = [];
  late StreamController<List<Book>> _streamController;
  static const String _fileName = 'books.json';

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
          _inMemory.add(Book.fromMap(item, item['id'] ?? ''));
        }
      }
    } catch (e) {
      print('Error loading books: $e');
    }
  }

  Future<void> _saveToFile() async {
    try {
      // Skip file operations on web
      if (kIsWeb) return;

      final path = await _filePath;
      final file = io.File(path);
      final jsonList = _inMemory.map((b) => b.toMap()).toList();
      await file.writeAsString(jsonEncode(jsonList));
    } catch (e) {
      print('Error saving books: $e');
    }
  }

  Future<List<Book>> getBooks() async {
    if (FirebaseService.isInitialized) {
      final snap = await FirebaseService.booksRef().get();
      return snap.docs.map((d) => Book.fromMap(d.data(), d.id)).toList();
    }
    if (_inMemory.isEmpty) {
      await _loadFromFile();
    }
    return List.from(_inMemory);
  }

  Stream<List<Book>> watchBooks() {
    if (FirebaseService.isInitialized) {
      return FirebaseService.booksRef().snapshots().map((snap) =>
          snap.docs.map((d) => Book.fromMap(d.data(), d.id)).toList());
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

  Future<void> addBook(Book b) async {
    if (FirebaseService.isInitialized) {
      await FirebaseService.booksRef().add(b.toMap());
      return;
    }
    _inMemory.add(b);
    await _saveToFile();
    _streamController.sink.add(List.from(_inMemory));
  }

  Future<void> updateBook(int index, Book b) async {
    if (FirebaseService.isInitialized) {
      // Firebase update logic would go here
      return;
    }
    if (index >= 0 && index < _inMemory.length) {
      _inMemory[index] = b;
      await _saveToFile();
      _streamController.sink.add(List.from(_inMemory));
    }
  }

  Future<void> deleteBook(int index) async {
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

  /// Upload a file to Firebase Storage and return the download URL
  Future<String?> uploadFile(PlatformFile file) async {
    if (!FirebaseService.isInitialized) return null;
    try {
      final ref = FirebaseService.storageRef().child('books/${file.name}');
      final uploadTask = ref.putData(file.bytes!);
      final snapshot = await uploadTask.whenComplete(() {});
      return await snapshot.ref.getDownloadURL();
    } catch (e) {
      print('Error uploading file: $e');
      return null;
    }
  }

  /// Pick a file using file picker
  Future<PlatformFile?> pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx', 'ppt', 'pptx'],
    );
    if (result != null && result.files.isNotEmpty) {
      return result.files.first;
    }
    return null;
  }
}
