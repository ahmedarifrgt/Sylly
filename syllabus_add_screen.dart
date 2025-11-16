import 'package:flutter/material.dart';
import '../../models/syllabus.dart';

class SyllabusAddScreen extends StatefulWidget {
  static const routeName = '/syllabus/add';
  const SyllabusAddScreen({Key? key}) : super(key: key);

  @override
  State<SyllabusAddScreen> createState() => _SyllabusAddScreenState();
}

class _SyllabusAddScreenState extends State<SyllabusAddScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _subjectsCtrl = TextEditingController();

  void _onSubmit() {
    if (!_formKey.currentState!.validate()) return;
    final subjects = _subjectsCtrl.text
        .split(',')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();
    final syllabus = Syllabus(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: _titleCtrl.text.trim(),
      description: _descCtrl.text.trim(),
      subjects: subjects,
    );
    Navigator.pop(context, syllabus);
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _subjectsCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Syllabus')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _titleCtrl,
                decoration: const InputDecoration(labelText: 'Title'),
                validator: (v) =>
                    (v ?? '').trim().isEmpty ? 'Enter a title' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _descCtrl,
                decoration: const InputDecoration(labelText: 'Description'),
                maxLines: 3,
                validator: (v) =>
                    (v ?? '').trim().isEmpty ? 'Enter a description' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _subjectsCtrl,
                decoration: const InputDecoration(
                  labelText: 'Subjects (comma-separated)',
                  hintText: 'Math, Science, English',
                ),
                validator: (v) => (v ?? '').trim().isEmpty
                    ? 'Enter at least one subject'
                    : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(onPressed: _onSubmit, child: const Text('Save')),
            ],
          ),
        ),
      ),
    );
  }
}
