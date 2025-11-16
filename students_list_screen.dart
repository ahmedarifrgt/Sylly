import 'package:flutter/material.dart';
import '../../models/student.dart';
import '../../services/student_repository.dart';
import 'student_add_screen.dart';

class StudentsListScreen extends StatefulWidget {
  static const routeName = '/students';
  const StudentsListScreen({Key? key}) : super(key: key);

  @override
  State<StudentsListScreen> createState() => _StudentsListScreenState();
}

class _StudentsListScreenState extends State<StudentsListScreen> {
  late List<Student> students = [];

  Future<void> _openAdd(BuildContext context) async {
    final result =
        await Navigator.pushNamed(context, StudentAddScreen.routeName)
            as Student?;
    if (result != null) {
      await StudentRepository.instance.addStudent(result);
    }
  }

  Future<void> _openEdit(
      BuildContext context, int index, Student student) async {
    final result =
        await Navigator.pushNamed(context, StudentAddScreen.routeName)
            as Student?;
    if (result != null) {
      await StudentRepository.instance.updateStudent(index, result);
    }
  }

  void _deleteStudent(int index) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Student'),
        content: const Text('Are you sure you want to delete this student?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              StudentRepository.instance.deleteStudent(index);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Students')),
      body: StreamBuilder<List<Student>>(
        stream: StudentRepository.instance.watchStudents(),
        initialData: const [],
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting &&
              (snap.data?.isEmpty ?? true)) {
            return const Center(child: CircularProgressIndicator());
          }
          students = snap.data ?? [];
          if (students.isEmpty)
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text('No students yet. Click + to add one.'),
              ),
            );
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: students.length,
            itemBuilder: (context, i) {
              final s = students[i];
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: ListTile(
                  title: Text(s.name),
                  subtitle: Text('${s.email}\n${s.phone}'),
                  trailing: PopupMenuButton(
                    itemBuilder: (ctx) => [
                      PopupMenuItem(
                        child: const Row(
                          children: [
                            Icon(Icons.edit, size: 18),
                            SizedBox(width: 8),
                            Text('Edit'),
                          ],
                        ),
                        onTap: () => _openEdit(context, i, s),
                      ),
                      PopupMenuItem(
                        child: const Row(
                          children: [
                            Icon(Icons.delete, size: 18, color: Colors.red),
                            SizedBox(width: 8),
                            Text('Delete', style: TextStyle(color: Colors.red)),
                          ],
                        ),
                        onTap: () => _deleteStudent(i),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openAdd(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}
