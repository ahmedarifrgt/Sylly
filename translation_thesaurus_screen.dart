import 'package:flutter/material.dart';

class TranslationThesaurusScreen extends StatefulWidget {
  static const routeName = '/translation-thesaurus';
  const TranslationThesaurusScreen({Key? key}) : super(key: key);

  @override
  State<TranslationThesaurusScreen> createState() =>
      _TranslationThesaurusScreenState();
}

class _TranslationThesaurusScreenState extends State<TranslationThesaurusScreen>
    with SingleTickerProviderStateMixin {
  late TextEditingController _searchController;
  late TabController _tabController;

  // Comprehensive word database with translations, synonyms, and antonyms
  final List<Map<String, dynamic>> _wordDatabase = [
    {
      'english': 'Happy',
      'bangla': 'সুখী',
      'synonyms': ['Joyful', 'Cheerful', 'Delighted', 'Pleased'],
      'antonyms': ['Sad', 'Unhappy', 'Miserable', 'Gloomy']
    },
    {
      'english': 'Beautiful',
      'bangla': 'সুন্দর',
      'synonyms': ['Pretty', 'Lovely', 'Attractive', 'Gorgeous'],
      'antonyms': ['Ugly', 'Hideous', 'Plain', 'Unsightly']
    },
    {
      'english': 'Big',
      'bangla': 'বড়',
      'synonyms': ['Large', 'Huge', 'Enormous', 'Vast'],
      'antonyms': ['Small', 'Tiny', 'Little', 'Minute']
    },
    {
      'english': 'Bright',
      'bangla': 'উজ্জ্বল',
      'synonyms': ['Luminous', 'Shining', 'Brilliant', 'Radiant'],
      'antonyms': ['Dark', 'Dim', 'Dull', 'Gloomy']
    },
    {
      'english': 'Clever',
      'bangla': 'চতুর',
      'synonyms': ['Intelligent', 'Smart', 'Wise', 'Brilliant'],
      'antonyms': ['Stupid', 'Foolish', 'Dumb', 'Ignorant']
    },
    {
      'english': 'Cold',
      'bangla': 'ঠান্ডা',
      'synonyms': ['Freezing', 'Chilly', 'Frosty', 'Cool'],
      'antonyms': ['Hot', 'Warm', 'Boiling', 'Scorching']
    },
    {
      'english': 'Dangerous',
      'bangla': 'বিপদজনক',
      'synonyms': ['Risky', 'Hazardous', 'Perilous', 'Unsafe'],
      'antonyms': ['Safe', 'Secure', 'Protected', 'Harmless']
    },
    {
      'english': 'Easy',
      'bangla': 'সহজ',
      'synonyms': ['Simple', 'Effortless', 'Uncomplicated', 'Straightforward'],
      'antonyms': ['Difficult', 'Hard', 'Complex', 'Challenging']
    },
    {
      'english': 'Fast',
      'bangla': 'দ্রুত',
      'synonyms': ['Quick', 'Rapid', 'Swift', 'Speedy'],
      'antonyms': ['Slow', 'Sluggish', 'Gradual', 'Leisurely']
    },
    {
      'english': 'Good',
      'bangla': 'ভালো',
      'synonyms': ['Excellent', 'Fine', 'Great', 'Wonderful'],
      'antonyms': ['Bad', 'Poor', 'Evil', 'Terrible']
    },
    {
      'english': 'Hot',
      'bangla': 'গরম',
      'synonyms': ['Burning', 'Scorching', 'Blazing', 'Warm'],
      'antonyms': ['Cold', 'Cool', 'Freezing', 'Chilly']
    },
    {
      'english': 'Kind',
      'bangla': 'দয়ালু',
      'synonyms': ['Compassionate', 'Gentle', 'Caring', 'Benevolent'],
      'antonyms': ['Cruel', 'Mean', 'Harsh', 'Unkind']
    },
    {
      'english': 'Long',
      'bangla': 'দীর্ঘ',
      'synonyms': ['Extended', 'Lengthy', 'Elongated', 'Expansive'],
      'antonyms': ['Short', 'Brief', 'Concise', 'Abbreviated']
    },
    {
      'english': 'New',
      'bangla': 'নতুন',
      'synonyms': ['Fresh', 'Modern', 'Recent', 'Latest'],
      'antonyms': ['Old', 'Ancient', 'Obsolete', 'Aged']
    },
    {
      'english': 'Quiet',
      'bangla': 'নীরব',
      'synonyms': ['Silent', 'Peaceful', 'Still', 'Hushed'],
      'antonyms': ['Loud', 'Noisy', 'Raucous', 'Clamorous']
    },
    {
      'english': 'Rich',
      'bangla': 'সমৃদ্ধ',
      'synonyms': ['Wealthy', 'Prosperous', 'Affluent', 'Well-off'],
      'antonyms': ['Poor', 'Destitute', 'Impoverished', 'Needy']
    },
    {
      'english': 'Strong',
      'bangla': 'শক্তিশালী',
      'synonyms': ['Powerful', 'Mighty', 'Robust', 'Sturdy'],
      'antonyms': ['Weak', 'Feeble', 'Frail', 'Fragile']
    },
    {
      'english': 'Sweet',
      'bangla': 'মিষ্টি',
      'synonyms': ['Sugary', 'Delicious', 'Tasty', 'Honey-like'],
      'antonyms': ['Bitter', 'Sour', 'Salty', 'Unpleasant']
    },
    {
      'english': 'Thick',
      'bangla': 'ঘন',
      'synonyms': ['Dense', 'Heavy', 'Chunky', 'Substantial'],
      'antonyms': ['Thin', 'Slim', 'Slender', 'Fine']
    },
    {
      'english': 'Wet',
      'bangla': 'ভিজা',
      'synonyms': ['Damp', 'Moist', 'Soaked', 'Dripping'],
      'antonyms': ['Dry', 'Parched', 'Arid', 'Desiccated']
    },
    {
      'english': 'Sylly',
      'bangla': 'সিলি (অ্যাপ-নাম)',
      'synonyms': ['Sylly App', 'Syllabus Manager', 'Study Companion'],
      'antonyms': ['None']
    },
  ];

  List<Map<String, dynamic>> _searchResults = [];
  int _selectedTabIndex = 0;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _tabController = TabController(length: 3, vsync: this);
    _searchController.addListener(_performSearch);
  }

  void _performSearch() {
    final query = _searchController.text.toLowerCase().trim();
    setState(() {
      if (query.isEmpty) {
        _searchResults = [];
      } else {
        _searchResults = _wordDatabase
            .where((item) =>
                item['english'].toLowerCase().contains(query) ||
                item['bangla'].toLowerCase().contains(query))
            .toList();
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Translation & Thesaurus'),
        elevation: 0,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
        bottom: TabBar(
          controller: _tabController,
          onTap: (index) {
            setState(() => _selectedTabIndex = index);
          },
          tabs: const [
            Tab(icon: Icon(Icons.translate), text: 'Translation'),
            Tab(icon: Icon(Icons.check_circle), text: 'Synonyms'),
            Tab(icon: Icon(Icons.block), text: 'Antonyms'),
          ],
        ),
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
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search),
                  hintText: 'Search word (English or Bangla)...',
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
            ),
            Expanded(
              child: _searchResults.isEmpty
                  ? Center(
                      child: Text(
                        _searchController.text.isEmpty
                            ? 'Start typing to search'
                            : 'No results found',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: Theme.of(context)
                                  .colorScheme
                                  .onBackground
                                  .withOpacity(0.5),
                            ),
                      ),
                    )
                  : TabBarView(
                      controller: _tabController,
                      children: [
                        // Translation Tab
                        _buildTranslationTab(),
                        // Synonyms Tab
                        _buildSynonymsTab(),
                        // Antonyms Tab
                        _buildAntonymsTab(),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTranslationTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: _searchResults.length,
      itemBuilder: (context, index) {
        final word = _searchResults[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'English',
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurface
                                      .withOpacity(0.6),
                                ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            word['english'],
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            'বাংলা',
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurface
                                      .withOpacity(0.6),
                                ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            word['bangla'],
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color:
                                      Theme.of(context).colorScheme.secondary,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSynonymsTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: _searchResults.length,
      itemBuilder: (context, index) {
        final word = _searchResults[index];
        final synonyms = word['synonyms'] as List<String>;
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  word['english'],
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Synonyms (সমার্থক শব্দ)',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withOpacity(0.7),
                      ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: synonyms
                      .map((synonym) => Chip(
                            label: Text(synonym),
                            backgroundColor: Theme.of(context)
                                .colorScheme
                                .primary
                                .withOpacity(0.2),
                            labelStyle: TextStyle(
                              color: Theme.of(context).colorScheme.primary,
                              fontWeight: FontWeight.w500,
                            ),
                          ))
                      .toList(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildAntonymsTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: _searchResults.length,
      itemBuilder: (context, index) {
        final word = _searchResults[index];
        final antonyms = word['antonyms'] as List<String>;
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  word['english'],
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Antonyms (বিপরীত শব্দ)',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withOpacity(0.7),
                      ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: antonyms
                      .map((antonym) => Chip(
                            label: Text(antonym),
                            backgroundColor: Theme.of(context)
                                .colorScheme
                                .error
                                .withOpacity(0.2),
                            labelStyle: TextStyle(
                              color: Theme.of(context).colorScheme.error,
                              fontWeight: FontWeight.w500,
                            ),
                          ))
                      .toList(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
