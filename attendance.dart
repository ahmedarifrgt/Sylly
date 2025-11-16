class Attendance {
  final String id;
  final String studentId;
  final DateTime date;
  final String status; // e.g., 'present', 'absent', 'late'

  Attendance({
    required this.id,
    required this.studentId,
    required this.date,
    required this.status,
  });

  factory Attendance.fromMap(Map<String, dynamic> m, String id) => Attendance(
        id: id,
        studentId: m['studentId'] ?? '',
        date: DateTime.parse(m['date'] ?? DateTime.now().toIso8601String()),
        status: m['status'] ?? 'absent',
      );

  Map<String, dynamic> toMap() => {
        'studentId': studentId,
        'date': date.toIso8601String(),
        'status': status,
      };
}
