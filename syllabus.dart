class Syllabus {
  final String id;
  final String title;
  final String description;
  final List<String> subjects;

  Syllabus({
    required this.id,
    required this.title,
    required this.description,
    required this.subjects,
  });

  factory Syllabus.fromMap(Map<String, dynamic> m, String id) => Syllabus(
        id: id,
        title: m['title'] ?? '',
        description: m['description'] ?? '',
        subjects: List<String>.from(m['subjects'] ?? []),
      );

  Map<String, dynamic> toMap() => {
        'title': title,
        'description': description,
        'subjects': subjects,
      };
}
