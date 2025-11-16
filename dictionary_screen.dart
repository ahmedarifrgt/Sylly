import 'package:flutter/material.dart';
import '../../utils/constants.dart';

class DictionaryScreen extends StatefulWidget {
  static const routeName = '/dictionary';
  const DictionaryScreen({Key? key}) : super(key: key);

  @override
  State<DictionaryScreen> createState() => _DictionaryScreenState();
}

class _DictionaryScreenState extends State<DictionaryScreen> {
  late TextEditingController _searchController;
  final List<Map<String, String>> _dictionary = [
    {
      'word': 'Algorithm',
      'definition':
          'A step-by-step procedure for solving a problem or accomplishing a task.'
    },
    {
      'word': 'API',
      'definition':
          'Application Programming Interface - a set of rules for software communication.'
    },
    {
      'word': 'Backend',
      'definition': 'The server-side of an application that processes data.'
    },
    {
      'word': 'Database',
      'definition':
          'A structured collection of data stored and accessed electronically.'
    },
    {
      'word': 'Frontend',
      'definition':
          'The user-facing side of an application - what users interact with.'
    },
    {
      'word': 'Framework',
      'definition':
          'A pre-built structure providing tools for software development.'
    },
    {
      'word': 'Function',
      'definition': 'A reusable block of code that performs a specific task.'
    },
    {
      'word': 'HTTP',
      'definition':
          'HyperText Transfer Protocol - the protocol for web communication.'
    },
    {
      'word': 'Loop',
      'definition':
          'A control structure that repeats a block of code multiple times.'
    },
    {
      'word': 'Variable',
      'definition': 'A named storage location holding a value that can change.'
    },
  ];

  List<Map<String, String>> _filteredDictionary = [];

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _filteredDictionary = _dictionary;
    _searchController.addListener(_filterDictionary);
  }

  void _filterDictionary() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _filteredDictionary = _dictionary;
      } else {
        _filteredDictionary = _dictionary
            .where((item) =>
                item['word']!.toLowerCase().contains(query) ||
                item['definition']!.toLowerCase().contains(query))
            .toList();
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dictionary'),
        elevation: 0,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Theme.of(context).colorScheme.primary.withOpacity(0.05),
              Theme.of(context).colorScheme.background,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: kPagePadding,
          child: Column(
            children: [
              const SizedBox(height: 12),
              TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search),
                  hintText: 'Search dictionary...',
                  filled: true,
                  fillColor: Theme.of(context).colorScheme.surface,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 0, horizontal: 12),
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: _filteredDictionary.isEmpty
                    ? Center(
                        child: Text(
                          'No matches found',
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge
                              ?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onBackground
                                      .withOpacity(0.5)),
                        ),
                      )
                    : ListView.builder(
                        itemCount: _filteredDictionary.length,
                        itemBuilder: (ctx, i) {
                          final item = _filteredDictionary[i];
                          return Card(
                            margin: const EdgeInsets.only(bottom: 12),
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item['word']!,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                          fontWeight: FontWeight.w600,
                                          color: Theme.of(context)
                                              .colorScheme
                                              .primary,
                                        ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    item['definition']!,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .onBackground
                                              .withOpacity(0.8),
                                          height: 1.4,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
