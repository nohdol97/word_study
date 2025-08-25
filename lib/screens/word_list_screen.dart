import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import '../models/word.dart';
import '../models/category.dart';
import '../services/database_service.dart';
import '../utils/constants.dart';
import '../widgets/word_detail_dialog.dart';
import 'add_edit_word_screen.dart';

class WordListScreen extends StatefulWidget {
  const WordListScreen({super.key});

  @override
  State<WordListScreen> createState() => _WordListScreenState();
}

class _WordListScreenState extends State<WordListScreen> {
  final DatabaseService _databaseService = DatabaseService();
  List<Word> _words = [];
  List<Word> _filteredWords = [];
  bool _isLoading = true;
  String _selectedCategory = 'all';
  String _searchQuery = '';
  bool _showMemorizedOnly = false;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadWords();
  }

  Future<void> _loadWords() async {
    setState(() => _isLoading = true);
    final words = await _databaseService.getAllWords();
    setState(() {
      _words = words;
      _filterWords();
      _isLoading = false;
    });
  }

  void _filterWords() {
    setState(() {
      _filteredWords = _words.where((word) {
        // Category filter
        if (_selectedCategory != 'all' && word.category != _selectedCategory) {
          return false;
        }
        
        // Memorized filter
        if (_showMemorizedOnly && !word.isMemorized) {
          return false;
        }
        
        // Search filter
        if (_searchQuery.isNotEmpty) {
          final query = _searchQuery.toLowerCase();
          return word.english.toLowerCase().contains(query) ||
                 word.korean.toLowerCase().contains(query);
        }
        
        return true;
      }).toList();
    });
  }

  Future<void> _toggleMemorized(Word word) async {
    final updatedWord = word.copyWith(
      isMemorized: !word.isMemorized,
      lastReviewDate: DateTime.now(),
    );
    
    await _databaseService.updateWord(updatedWord);
    await _loadWords();
  }

  void _showWordDetail(Word word) {
    showDialog(
      context: context,
      builder: (context) => WordDetailDialog(word: word),
    );
  }

  Future<void> _navigateToAddEdit([Word? word]) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddEditWordScreen(word: word),
      ),
    );
    
    if (result == true) {
      _loadWords();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Word List'),
        backgroundColor: AppColors.cardBackground,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _navigateToAddEdit(),
          ),
          IconButton(
            icon: Icon(
              _showMemorizedOnly ? Icons.star : Icons.star_outline,
              color: _showMemorizedOnly ? Colors.amber : null,
            ),
            onPressed: () {
              setState(() {
                _showMemorizedOnly = !_showMemorizedOnly;
                _filterWords();
              });
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _navigateToAddEdit(),
        icon: const Icon(Icons.add),
        label: const Text('Add Word'),
        backgroundColor: AppColors.primary,
      ),
      body: Column(
        children: [
          // Search and Filter Section
          Container(
            color: AppColors.cardBackground,
            padding: const EdgeInsets.all(AppSpacing.m),
            child: Column(
              children: [
                // Search Bar
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search words...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchController.clear();
                              setState(() {
                                _searchQuery = '';
                                _filterWords();
                              });
                            },
                          )
                        : null,
                    filled: true,
                    fillColor: AppColors.background,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppRadius.medium),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.m),
                  ),
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                      _filterWords();
                    });
                  },
                ),
                const SizedBox(height: AppSpacing.m),
                
                // Category Filter
                SizedBox(
                  height: 40,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      _buildCategoryChip('all', 'All', Icons.all_inclusive),
                      ...Categories.all.map((category) => 
                        _buildCategoryChip(
                          category.name,
                          category.displayName,
                          category.icon,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          // Statistics Bar
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.m,
              vertical: AppSpacing.s,
            ),
            color: AppColors.primary.withOpacity(0.1),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${_filteredWords.length} words',
                  style: AppTextStyles.body2.copyWith(fontWeight: FontWeight.w500),
                ),
                Text(
                  '${_filteredWords.where((w) => w.isMemorized).length} memorized',
                  style: AppTextStyles.body2.copyWith(
                    color: AppColors.success,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          
          // Word List
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _filteredWords.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.search_off,
                              size: 64,
                              color: AppColors.textSecondary.withOpacity(0.5),
                            ),
                            const SizedBox(height: AppSpacing.m),
                            Text(
                              'No words found',
                              style: AppTextStyles.body1.copyWith(
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.only(bottom: AppSpacing.xxl),
                        itemCount: _filteredWords.length,
                        itemBuilder: (context, index) {
                          final word = _filteredWords[index];
                          return _buildWordItem(word);
                        },
                      ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChip(String value, String label, IconData icon) {
    final isSelected = _selectedCategory == value;
    return Padding(
      padding: const EdgeInsets.only(right: AppSpacing.s),
      child: FilterChip(
        selected: isSelected,
        label: Row(
          children: [
            Icon(icon, size: 16),
            const SizedBox(width: AppSpacing.xs),
            Text(label),
          ],
        ),
        onSelected: (selected) {
          setState(() {
            _selectedCategory = value;
            _filterWords();
          });
        },
        selectedColor: AppColors.primary.withOpacity(0.2),
        checkmarkColor: AppColors.primary,
      ),
    );
  }

  Widget _buildWordItem(Word word) {
    final category = Categories.getByName(word.category);
    
    return Slidable(
      endActionPane: ActionPane(
        motion: const ScrollMotion(),
        children: [
          SlidableAction(
            onPressed: (_) => _toggleMemorized(word),
            backgroundColor: word.isMemorized ? Colors.grey : AppColors.success,
            foregroundColor: Colors.white,
            icon: word.isMemorized ? Icons.star_outline : Icons.star,
            label: word.isMemorized ? 'Unmark' : 'Memorize',
          ),
          SlidableAction(
            onPressed: (_) => _navigateToAddEdit(word),
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            icon: Icons.edit,
            label: 'Edit',
          ),
        ],
      ),
      child: InkWell(
        onTap: () => _showWordDetail(word),
        child: Container(
          margin: const EdgeInsets.symmetric(
            horizontal: AppSpacing.m,
            vertical: AppSpacing.xs,
          ),
          padding: const EdgeInsets.all(AppSpacing.m),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(AppRadius.medium),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              // Category Icon
              Container(
                padding: const EdgeInsets.all(AppSpacing.s),
                decoration: BoxDecoration(
                  color: category.color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppRadius.medium),
                ),
                child: Icon(
                  category.icon,
                  color: category.color,
                  size: 24,
                ),
              ),
              const SizedBox(width: AppSpacing.m),
              
              // Word Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          word.english,
                          style: AppTextStyles.body1.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (word.pronunciation != null) ...[
                          const SizedBox(width: AppSpacing.s),
                          Text(
                            '[${word.pronunciation}]',
                            style: AppTextStyles.caption.copyWith(
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      word.korean,
                      style: AppTextStyles.body2,
                    ),
                    if (word.examples.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        word.examples.first,
                        style: AppTextStyles.caption.copyWith(
                          fontStyle: FontStyle.italic,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ],
                ),
              ),
              
              // Memorized Indicator
              if (word.isMemorized)
                Icon(
                  Icons.check_circle,
                  color: AppColors.success,
                  size: 24,
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}