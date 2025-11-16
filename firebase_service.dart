import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import '../firebase_options.dart';

/// Centralized Firebase initialization and lightweight helpers.
class FirebaseService {
  FirebaseService._();

  static bool _initialized = false;
  static FirebaseApp? _app;
  static FirebaseFirestore? _firestore;

  /// Initialize Firebase. If initialization fails, the app continues
  /// but `isInitialized` will be false and Firestore calls will throw.
  static Future<void> initialize() async {
    if (_initialized) return;
    try {
      _app = await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      _firestore = FirebaseFirestore.instance;
      _initialized = true;
    } catch (e) {
      // Keep _initialized false; caller can proceed in offline/internal mode.
      _initialized = false;
      // You may want to log this in debug builds.
    }
  }

  static bool get isInitialized => _initialized;

  static FirebaseFirestore get firestore {
    if (!isInitialized || _firestore == null) {
      throw StateError(
        'Firebase not initialized. Call FirebaseService.initialize() and ensure success.',
      );
    }
    return _firestore!;
  }

  // Collection references
  static CollectionReference<Map<String, dynamic>> booksRef() =>
      firestore.collection('books');

  static CollectionReference<Map<String, dynamic>> studentsRef() =>
      firestore.collection('students');

  static CollectionReference<Map<String, dynamic>> syllabiRef() =>
      firestore.collection('syllabi');

  static CollectionReference<Map<String, dynamic>> onlineClassesRef() =>
      firestore.collection('onlineClasses');

  static CollectionReference<Map<String, dynamic>> attendanceRef() =>
      firestore.collection('attendance');

  // Firebase Storage reference
  static Reference storageRef() => FirebaseStorage.instance.ref();
}
