class OnlineClass {
  final String id;
  final String title;
  final DateTime date;
  final String time;
  final String link;
  final String description;

  OnlineClass({
    required this.id,
    required this.title,
    required this.date,
    required this.time,
    required this.link,
    required this.description,
  });

  factory OnlineClass.fromMap(Map<String, dynamic> m, String id) => OnlineClass(
        id: id,
        title: m['title'] ?? '',
        date: DateTime.parse(m['date'] ?? DateTime.now().toIso8601String()),
        time: m['time'] ?? '',
        link: m['link'] ?? '',
        description: m['description'] ?? '',
      );

  Map<String, dynamic> toMap() => {
        'title': title,
        'date': date.toIso8601String(),
        'time': time,
        'link': link,
        'description': description,
      };
}
