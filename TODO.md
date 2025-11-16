# TODO: Implement Missing Files and Screens for Sylly App

## 1. Implement Models
- [x] lib/models/student.dart: Student class with id, name, email, phone, etc.
- [x] lib/models/syllabus.dart: Syllabus class with id, title, description, subjects list.
- [x] lib/models/online_class.dart: OnlineClass class with id, title, date, time, link, description.
- [x] lib/models/attendance.dart: Attendance class with id, studentId, date, status.

## 2. Implement Repositories
- [x] lib/services/student_repository.dart: Similar to BookRepository for students.
- [x] lib/services/syllabus_repository.dart: Repository for syllabi.
- [x] lib/services/online_class_repository.dart: Repository for online classes.
- [x] lib/services/attendance_repository.dart: Repository for attendance.

## 3. Update FirebaseService
- [x] lib/services/firebase_service.dart: Add collection references for students, syllabi, onlineClasses, attendance.

## 4. Implement Screens
- [x] lib/screens/salary/students_list_screen.dart: List students with add button.
- [x] lib/screens/salary/student_add_screen.dart: Form to add student.
- [x] lib/screens/syllabus/syllabus_list_screen.dart: List syllabi with add button.
- [x] lib/screens/syllabus/syllabus_detail_screen.dart: Detail view for syllabus.
- [x] lib/screens/online_classes/online_class_list_screen.dart: List online classes with add button.
- [x] lib/screens/online_classes/online_class_add_screen.dart: Form to add online class.
- [x] lib/screens/day_manager/day_manager_screen.dart: Screen for managing attendance/day.

## 5. Update App Navigation
- [x] lib/app.dart: Add routes for all new screens.
- [x] lib/screens/home_screen.dart: Add onTap navigation for Students, Syllabus, Online Classes tiles.

## 6. Testing
- [ ] Run app and test navigation to all screens.
- [ ] Test adding/viewing data for each feature.
