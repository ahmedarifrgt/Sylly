import 'package:flutter/material.dart';
import '../../models/attendance.dart';
import '../../models/student.dart';
import '../../services/attendance_repository.dart';
import '../../services/student_repository.dart';

class DayManagerScreen extends StatefulWidget {
  static const routeName = '/day-manager';
  const DayManagerScreen({Key? key}) : super(key: key);

  @override
  State<DayManagerScreen> createState() => _DayManagerScreenState();
}

class _DayManagerScreenState extends State<DayManagerScreen> {
  DateTime _selectedDate = DateTime.now();
  List<Student> _students = [];
  Map<String, String> _attendanceStatus = {};

  @override
  void initState() {
    super.initState();
    _loadStudents();
  }

  Future<void> _loadStudents() async {
    final students = await StudentRepository.instance.getStudents();
    setState(() {
      _students = students;
      _attendanceStatus = {for (var s in students) s.id: 'present'};
    });
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _saveAttendance() {
    for (var student in _students) {
      final attendance = Attendance(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        studentId: student.id,
        date: _selectedDate,
        status: _attendanceStatus[student.id] ?? 'absent',
      );
      AttendanceRepository.instance.addAttendance(attendance);
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Attendance saved')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Day Manager')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                      'Date: ${_selectedDate.toLocal().toString().split(' ')[0]}'),
                ),
                TextButton(
                  onPressed: () => _selectDate(context),
                  child: const Text('Select Date'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: _students.length,
                itemBuilder: (context, i) {
                  final student = _students[i];
                  return Card(
                    child: ListTile(
                      title: Text(student.name),
                      trailing: DropdownButton<String>(
                        value: _attendanceStatus[student.id],
                        items: const [
                          DropdownMenuItem(
                              value: 'present', child: Text('Present')),
                          DropdownMenuItem(
                              value: 'absent', child: Text('Absent')),
                          DropdownMenuItem(value: 'late', child: Text('Late')),
                        ],
                        onChanged: (value) {
                          setState(() {
                            _attendanceStatus[student.id] = value!;
                          });
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
            ElevatedButton(
              onPressed: _saveAttendance,
              child: const Text('Save Attendance'),
            ),
          ],
        ),
      ),
    );
  }
}
