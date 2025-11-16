import 'package:flutter/material.dart';
import '../../models/online_class.dart';
import '../../services/online_class_repository.dart';
import 'online_class_add_screen.dart';

class OnlineClassListScreen extends StatefulWidget {
  static const routeName = '/online-classes';
  const OnlineClassListScreen({Key? key}) : super(key: key);

  @override
  State<OnlineClassListScreen> createState() => _OnlineClassListScreenState();
}

class _OnlineClassListScreenState extends State<OnlineClassListScreen> {
  late List<OnlineClass> classes = [];

  Future<void> _openAdd(BuildContext context) async {
    final result =
        await Navigator.pushNamed(context, OnlineClassAddScreen.routeName)
            as OnlineClass?;
    if (result != null) {
      await OnlineClassRepository.instance.addOnlineClass(result);
    }
  }

  Future<void> _openEdit(
      BuildContext context, int index, OnlineClass onlineClass) async {
    final result =
        await Navigator.pushNamed(context, OnlineClassAddScreen.routeName)
            as OnlineClass?;
    if (result != null) {
      await OnlineClassRepository.instance.updateOnlineClass(index, result);
    }
  }

  void _deleteClass(int index) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Class'),
        content: const Text('Are you sure you want to delete this class?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              OnlineClassRepository.instance.deleteOnlineClass(index);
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
      appBar: AppBar(title: const Text('Online Classes')),
      body: StreamBuilder<List<OnlineClass>>(
        stream: OnlineClassRepository.instance.watchOnlineClasses(),
        initialData: const [],
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting &&
              (snap.data?.isEmpty ?? true)) {
            return const Center(child: CircularProgressIndicator());
          }
          classes = snap.data ?? [];
          if (classes.isEmpty)
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text('No online classes yet. Click + to add one.'),
              ),
            );
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: classes.length,
            itemBuilder: (context, i) {
              final c = classes[i];
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: ListTile(
                  title: Text(c.title),
                  subtitle: Text(
                      '${c.date.toLocal().toString().split(' ')[0]} at ${c.time}'),
                  trailing: PopupMenuButton(
                    itemBuilder: (ctx) => [
                      PopupMenuItem(
                        child: const Row(
                          children: [
                            Icon(Icons.edit, size: 18),
                            SizedBox(width: 8),
                            Text('Edit'),
                          ],
                        ),
                        onTap: () => _openEdit(context, i, c),
                      ),
                      PopupMenuItem(
                        child: const Row(
                          children: [
                            Icon(Icons.delete, size: 18, color: Colors.red),
                            SizedBox(width: 8),
                            Text('Delete', style: TextStyle(color: Colors.red)),
                          ],
                        ),
                        onTap: () => _deleteClass(i),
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
