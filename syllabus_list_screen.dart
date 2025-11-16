import 'package:flutter/material.dart';
import '../../models/syllabus.dart';
import '../../services/syllabus_repository.dart';
import 'syllabus_detail_screen.dart';
import 'syllabus_add_screen.dart';

class SyllabusListScreen extends StatefulWidget {
  static const routeName = '/syllabus';
  const SyllabusListScreen({Key? key}) : super(key: key);

  @override
  State<SyllabusListScreen> createState() => _SyllabusListScreenState();
}

class _SyllabusListScreenState extends State<SyllabusListScreen> {
  late List<Syllabus> syllabi = [];

  Future<void> _openAdd(BuildContext context) async {
    final result = await Navigator.push<Syllabus?>(
      context,
      MaterialPageRoute(builder: (_) => const SyllabusAddScreen()),
    );
    if (result != null) {
      await SyllabusRepository.instance.addSyllabus(result);
    }
  }

  Future<void> _openEdit(
      BuildContext context, int index, Syllabus syllabus) async {
    final result = await Navigator.push<Syllabus?>(
      context,
      MaterialPageRoute(builder: (_) => const SyllabusAddScreen()),
    );
    if (result != null) {
      await SyllabusRepository.instance.updateSyllabus(index, result);
    }
  }

  void _deleteSyllabus(int index) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Syllabus'),
        content: const Text('Are you sure you want to delete this syllabus?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              SyllabusRepository.instance.deleteSyllabus(index);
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
      appBar: AppBar(title: const Text('Syllabus')),
      body: StreamBuilder<List<dynamic>>(
        stream: SyllabusRepository.instance.watchSyllabi(),
        initialData: const [],
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting &&
              (snap.data?.isEmpty ?? true)) {
            return const Center(child: CircularProgressIndicator());
          }
          syllabi = (snap.data ?? []).cast<Syllabus>();
          if (syllabi.isEmpty)
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text('No syllabi yet. Click + to add one.'),
              ),
            );
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: syllabi.length,
            itemBuilder: (context, i) {
              final s = syllabi[i];
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: ListTile(
                  title: Text(s.title),
                  subtitle: Text(s.description),
                  trailing: PopupMenuButton(
                    itemBuilder: (ctx) => [
                      PopupMenuItem(
                        child: const Row(
                          children: [
                            Icon(Icons.visibility, size: 18),
                            SizedBox(width: 8),
                            Text('View'),
                          ],
                        ),
                        onTap: () => Navigator.pushNamed(
                          context,
                          SyllabusDetailScreen.routeName,
                          arguments: s,
                        ),
                      ),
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
                        onTap: () => _deleteSyllabus(i),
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
