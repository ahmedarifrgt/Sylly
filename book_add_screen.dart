import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import '../../models/book.dart';
import '../../services/book_repository.dart';

class BookAddScreen extends StatefulWidget {
  static const routeName = '/books/add';
  const BookAddScreen({Key? key}) : super(key: key);

  @override
  State<BookAddScreen> createState() => _BookAddScreenState();
}

class _BookAddScreenState extends State<BookAddScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _authorCtrl = TextEditingController();
  PlatformFile? _selectedFile;
  bool _isUploading = false;

  void _pickFile() async {
    final file = await BookRepository.instance.pickFile();
    if (file != null) {
      setState(() {
        _selectedFile = file;
      });
    }
  }

  void _onSubmit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _isUploading = true;
    });

    String? fileUrl;
    String? fileName;
    if (_selectedFile != null) {
      fileUrl = await BookRepository.instance.uploadFile(_selectedFile!);
      fileName = _selectedFile!.name;
    }

    final book = Book(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: _titleCtrl.text.trim(),
      author: _authorCtrl.text.trim(),
      fileUrl: fileUrl,
      fileName: fileName,
    );

    setState(() {
      _isUploading = false;
    });

    Navigator.pop(context, book);
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _authorCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Book')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleCtrl,
                decoration: const InputDecoration(labelText: 'Title'),
                validator: (v) =>
                    (v ?? '').trim().isEmpty ? 'Enter a title' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _authorCtrl,
                decoration: const InputDecoration(labelText: 'Author'),
                validator: (v) =>
                    (v ?? '').trim().isEmpty ? 'Enter an author' : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _pickFile,
                child: const Text('Pick File (PDF, DOC, PPT)'),
              ),
              if (_selectedFile != null)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Text('Selected: ${_selectedFile!.name}'),
                ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _isUploading ? null : _onSubmit,
                child: _isUploading
                    ? const CircularProgressIndicator()
                    : const Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
