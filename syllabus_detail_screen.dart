import 'package:flutter/material.dart';
import '../../models/syllabus.dart';

class SyllabusDetailScreen extends StatelessWidget {
  static const routeName = '/syllabus/detail';
  const SyllabusDetailScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final syllabus = ModalRoute.of(context)!.settings.arguments as Syllabus;

    return Scaffold(
      appBar: AppBar(title: Text(syllabus.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Description:',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(syllabus.description),
            const SizedBox(height: 16),
            Text('Subjects:', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            ...syllabus.subjects.map((subject) => Text('• $subject')).toList(),
          ],
        ),
      ),
    );
  }
}
