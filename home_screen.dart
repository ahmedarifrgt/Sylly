import 'package:flutter/material.dart';
import '../widgets/dashboard_tile.dart';
import '../utils/constants.dart';
import 'books/books_list_screen.dart';
import 'salary/students_list_screen.dart';
import 'syllabus/syllabus_list_screen.dart';
import 'online_classes/online_class_list_screen.dart';
import 'day_manager/day_manager_screen.dart';
import 'dictionary/dictionary_screen.dart';
import 'translation_thesaurus/translation_thesaurus_screen.dart';
import 'calculator/calculator_screen.dart';
import 'about_screen.dart';
import '../services/student_repository.dart';
import '../services/online_class_repository.dart';
import '../services/syllabus_repository.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late TextEditingController _searchController;
  List<String> _filteredResults = [];

  final List<Map<String, String>> _allItems = [
    {
      'title': 'Books',
      'subtitle': 'Manage books',
      'route': BooksListScreen.routeName
    },
    {
      'title': 'Students',
      'subtitle': 'Student list',
      'route': StudentsListScreen.routeName
    },
    {
      'title': 'Syllabus',
      'subtitle': 'Manage syllabus',
      'route': SyllabusListScreen.routeName
    },
    {
      'title': 'Online Classes',
      'subtitle': 'Schedule class',
      'route': OnlineClassListScreen.routeName
    },
    {
      'title': 'Day Manager',
      'subtitle': 'Manage attendance',
      'route': DayManagerScreen.routeName
    },
    {
      'title': 'Dictionary',
      'subtitle': 'Learn key terms',
      'route': DictionaryScreen.routeName
    },
    {
      'title': 'Translation',
      'subtitle': 'English ↔ Bangla',
      'route': TranslationThesaurusScreen.routeName
    },
    {
      'title': 'Calculator',
      'subtitle': 'Do calculations',
      'route': CalculatorScreen.routeName
    },
  ];

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _searchController.addListener(_filterSearch);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterSearch() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _filteredResults = [];
      } else {
        _filteredResults = _allItems
            .where((item) =>
                item['title']!.toLowerCase().contains(query) ||
                item['subtitle']!.toLowerCase().contains(query))
            .map((item) => item['title']!)
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final tiles = [
      DashboardTile(
        icon: Icons.menu_book_rounded,
        title: 'Books',
        subtitle: 'Manage books',
        onTap: () => Navigator.pushNamed(context, BooksListScreen.routeName),
      ),
      DashboardTile(
        icon: Icons.school_rounded,
        title: 'Students',
        subtitle: 'Student list',
        onTap: () => Navigator.pushNamed(context, StudentsListScreen.routeName),
      ),
      DashboardTile(
        icon: Icons.assignment_rounded,
        title: 'Syllabus',
        subtitle: 'Manage syllabus',
        onTap: () => Navigator.pushNamed(context, SyllabusListScreen.routeName),
      ),
      DashboardTile(
        icon: Icons.video_camera_front_rounded,
        title: 'Online Classes',
        subtitle: 'Schedule class',
        onTap: () =>
            Navigator.pushNamed(context, OnlineClassListScreen.routeName),
      ),
      DashboardTile(
        icon: Icons.calendar_view_week_rounded,
        title: 'Day Manager',
        subtitle: 'Manage attendance',
        onTap: () => Navigator.pushNamed(context, DayManagerScreen.routeName),
      ),
      DashboardTile(
        icon: Icons.library_books_rounded,
        title: 'Dictionary',
        subtitle: 'Learn key terms',
        onTap: () => Navigator.pushNamed(context, DictionaryScreen.routeName),
      ),
      DashboardTile(
        icon: Icons.translate_rounded,
        title: 'Translation',
        subtitle: 'English ↔ Bangla',
        onTap: () =>
            Navigator.pushNamed(context, TranslationThesaurusScreen.routeName),
      ),
      DashboardTile(
        icon: Icons.calculate_rounded,
        title: 'Calculator',
        subtitle: 'Do calculations',
        onTap: () => Navigator.pushNamed(context, CalculatorScreen.routeName),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sylly'),
        elevation: 0,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
        actions: [
          IconButton(
              onPressed: () {}, icon: const Icon(Icons.notifications_outlined)),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: () => Navigator.pushNamed(context, AboutScreen.routeName),
              child: CircleAvatar(
                radius: 16,
                backgroundColor: Theme.of(context).colorScheme.surface,
                child: Icon(Icons.person, size: 18),
              ),
            ),
          ),
        ],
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Welcome back!',
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(fontWeight: FontWeight.w700)),
                        const SizedBox(height: 6),
                        Text('Manage your educational content with ease',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onBackground
                                        .withOpacity(0.7))),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    width: 44,
                    height: 44,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pushNamed(
                          context, SyllabusListScreen.routeName),
                      style: ElevatedButton.styleFrom(
                          shape: const CircleBorder(),
                          padding: const EdgeInsets.all(0)),
                      child: const Icon(Icons.add, size: 18),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              // Search
              TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search),
                  hintText: 'Search syllabus, books, students...',
                  filled: true,
                  fillColor: Theme.of(context).colorScheme.surface,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none),
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 0, horizontal: 12),
                ),
              ),
              const SizedBox(height: 16),
              // Search Results or Stats
              if (_filteredResults.isNotEmpty)
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListView.builder(
                      itemCount: _filteredResults.length,
                      itemBuilder: (ctx, i) {
                        final itemTitle = _filteredResults[i];
                        final item = _allItems
                            .firstWhere((e) => e['title'] == itemTitle);
                        return ListTile(
                          title: Text(itemTitle),
                          subtitle: Text(item['subtitle']!),
                          trailing:
                              const Icon(Icons.arrow_forward_ios, size: 16),
                          onTap: () =>
                              Navigator.pushNamed(context, item['route']!),
                        );
                      },
                    ),
                  ),
                )
              else
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        // Small stats row - live counts
                        Row(
                          children: [
                            Expanded(
                              child: StreamBuilder<List<dynamic>>(
                                stream: OnlineClassRepository.instance
                                    .watchOnlineClasses(),
                                builder: (context, snap) {
                                  final count = (snap.data ?? []).length;
                                  return Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .surface,
                                        borderRadius:
                                            BorderRadius.circular(12)),
                                    child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text('Classes',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .labelLarge
                                                  ?.copyWith(
                                                      color: Theme.of(context)
                                                          .colorScheme
                                                          .onSurface
                                                          .withOpacity(0.7))),
                                          const SizedBox(height: 6),
                                          Text(count.toString(),
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleMedium),
                                        ]),
                                  );
                                },
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: StreamBuilder<List<dynamic>>(
                                stream:
                                    StudentRepository.instance.watchStudents(),
                                builder: (context, snap) {
                                  final count = (snap.data ?? []).length;
                                  return Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .surface,
                                        borderRadius:
                                            BorderRadius.circular(12)),
                                    child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text('Students',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .labelLarge
                                                  ?.copyWith(
                                                      color: Theme.of(context)
                                                          .colorScheme
                                                          .onSurface
                                                          .withOpacity(0.7))),
                                          const SizedBox(height: 6),
                                          Text(count.toString(),
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleMedium),
                                        ]),
                                  );
                                },
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: StreamBuilder<List<dynamic>>(
                                stream:
                                    SyllabusRepository.instance.watchSyllabi(),
                                builder: (context, snap) {
                                  final count = (snap.data ?? []).length;
                                  return Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .surface,
                                        borderRadius:
                                            BorderRadius.circular(12)),
                                    child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text('Syllabi',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .labelLarge
                                                  ?.copyWith(
                                                      color: Theme.of(context)
                                                          .colorScheme
                                                          .onSurface
                                                          .withOpacity(0.7))),
                                          const SizedBox(height: 6),
                                          Text(count.toString(),
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .titleMedium),
                                        ]),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        GridView.count(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisCount: 2,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          children: tiles.map((t) => t).toList(),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
