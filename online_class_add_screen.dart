import 'package:flutter/material.dart';
import '../../models/online_class.dart';

class OnlineClassAddScreen extends StatefulWidget {
  static const routeName = '/online-classes/add';
  const OnlineClassAddScreen({Key? key}) : super(key: key);

  @override
  State<OnlineClassAddScreen> createState() => _OnlineClassAddScreenState();
}

class _OnlineClassAddScreenState extends State<OnlineClassAddScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _timeCtrl = TextEditingController();
  final _linkCtrl = TextEditingController();
  final _descriptionCtrl = TextEditingController();
  DateTime _selectedDate = DateTime.now();

  void _onSubmit() {
    if (!_formKey.currentState!.validate()) return;
    final onlineClass = OnlineClass(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: _titleCtrl.text.trim(),
      date: _selectedDate,
      time: _timeCtrl.text.trim(),
      link: _linkCtrl.text.trim(),
      description: _descriptionCtrl.text.trim(),
    );
    Navigator.pop(context, onlineClass);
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

  @override
  void dispose() {
    _titleCtrl.dispose();
    _timeCtrl.dispose();
    _linkCtrl.dispose();
    _descriptionCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Online Class')),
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
              const SizedBox(height: 12),
              TextFormField(
                controller: _timeCtrl,
                decoration:
                    const InputDecoration(labelText: 'Time (e.g., 10:00 AM)'),
                validator: (v) =>
                    (v ?? '').trim().isEmpty ? 'Enter a time' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _linkCtrl,
                decoration: const InputDecoration(labelText: 'Link'),
                validator: (v) =>
                    (v ?? '').trim().isEmpty ? 'Enter a link' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _descriptionCtrl,
                decoration: const InputDecoration(labelText: 'Description'),
                validator: (v) =>
                    (v ?? '').trim().isEmpty ? 'Enter a description' : null,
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
