import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:open_file/open_file.dart';
import 'dart:html' as html;
import '../../models/book.dart';
import '../../services/book_repository.dart';
import 'book_add_screen.dart';

class BooksListScreen extends StatefulWidget {
  static const routeName = '/books';
  const BooksListScreen({Key? key}) : super(key: key);

  @override
  State<BooksListScreen> createState() => _BooksListScreenState();
}

class _BooksListScreenState extends State<BooksListScreen> {
  late List<Book> books = [];

  Future<void> _openAdd(BuildContext context) async {
    final result =
        await Navigator.pushNamed(context, BookAddScreen.routeName) as Book?;
    if (result != null) {
      await BookRepository.instance.addBook(result);
    }
  }

  Future<void> _openEdit(BuildContext context, int index, Book book) async {
    final result =
        await Navigator.pushNamed(context, BookAddScreen.routeName) as Book?;
    if (result != null) {
      await BookRepository.instance.updateBook(index, result);
    }
  }

  void _deleteBook(int index) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Book'),
        content: const Text('Are you sure you want to delete this book?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              BookRepository.instance.deleteBook(index);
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
      appBar: AppBar(title: const Text('Books')),
      body: StreamBuilder<List<Book>>(
        stream: BookRepository.instance.watchBooks(),
        initialData: const [],
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting &&
              (snap.data?.isEmpty ?? true)) {
            return const Center(child: CircularProgressIndicator());
          }
          books = snap.data ?? [];
          if (books.isEmpty)
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text('No books yet. Click + to add one.'),
              ),
            );
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: books.length,
            itemBuilder: (context, i) {
              final b = books[i];
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: ListTile(
                  title: Text(b.title),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(b.author),
                      if (b.fileName != null)
                        Text(
                          'File: ${b.fileName}',
                          style:
                              const TextStyle(fontSize: 12, color: Colors.blue),
                        ),
                    ],
                  ),
                  trailing: PopupMenuButton(
                    itemBuilder: (ctx) => [
                      if (b.fileUrl != null)
                        PopupMenuItem(
                          child: const Row(
                            children: [
                              Icon(Icons.open_in_new, size: 18),
                              SizedBox(width: 8),
                              Text('Open File'),
                            ],
                          ),
                          onTap: () async {
                            if (b.fileUrl != null) {
                              if (kIsWeb) {
                                html.window.open(b.fileUrl!, '_blank');
                              } else {
                                await OpenFile.open(b.fileUrl!);
                              }
                            }
                          },
                        ),
                      PopupMenuItem(
                        child: const Row(
                          children: [
                            Icon(Icons.edit, size: 18),
                            SizedBox(width: 8),
                            Text('Edit'),
                          ],
                        ),
                        onTap: () => _openEdit(context, i, b),
                      ),
                      PopupMenuItem(
                        child: const Row(
                          children: [
                            Icon(Icons.delete, size: 18, color: Colors.red),
                            SizedBox(width: 8),
                            Text('Delete', style: TextStyle(color: Colors.red)),
                          ],
                        ),
                        onTap: () => _deleteBook(i),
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
