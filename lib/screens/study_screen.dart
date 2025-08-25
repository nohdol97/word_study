import 'package:flutter/material.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import '../models/word.dart';
import '../models/category.dart';
import '../services/database_service.dart';
import '../services/preferences_service.dart';
import '../services/tts_service.dart';
import '../utils/constants.dart';

class StudyScreen extends StatefulWidget {
  final String? category;
  
  const StudyScreen({super.key, this.category});

  @override
  State<StudyScreen> createState() => _StudyScreenState();
}

class _StudyScreenState extends State<StudyScreen> {
  final DatabaseService _databaseService = DatabaseService();
  final TTSService _ttsService = TTSService();
  List<Word> _words = [];
  int _currentIndex = 0;
  bool _isLoading = true;
  bool _isFlipped = false;
  int _memorizedCount = 0;
  
  @override
  void initState() {
    super.initState();
    _loadWords();
    _ttsService.initialize();
  }

  @override
  void dispose() {
    _ttsService.stop();
    super.dispose();
  }

  Future<void> _loadWords() async {
    setState(() => _isLoading = true);
    
    final words = widget.category != null
        ? await _databaseService.getUnmemorizedWords(category: widget.category)
        : await _databaseService.getUnmemorizedWords();
    
    // Shuffle words for random learning
    words.shuffle();
    
    // Limit to daily goal
    final dailyGoal = PreferencesService.getDailyGoal();
    final limitedWords = words.take(dailyGoal).toList();
    
    setState(() {
      _words = limitedWords;
      _isLoading = false;
    });
    
    if (_words.isEmpty) {
      _showCompletionDialog();
    } else {
      // Update study streak
      await PreferencesService.updateStudyStreak();
    }
  }

  void _nextWord() {
    if (_currentIndex < _words.length - 1) {
      setState(() {
        _currentIndex++;
        _isFlipped = false;
      });
    } else {
      _showCompletionDialog();
    }
  }

  void _previousWord() {
    if (_currentIndex > 0) {
      setState(() {
        _currentIndex--;
        _isFlipped = false;
      });
    }
  }

  Future<void> _markAsMemorized() async {
    final word = _words[_currentIndex];
    final updatedWord = word.copyWith(
      isMemorized: true,
      reviewCount: word.reviewCount + 1,
      lastReviewDate: DateTime.now(),
    );
    
    await _databaseService.updateWord(updatedWord);
    
    setState(() {
      _memorizedCount++;
      _words[_currentIndex] = updatedWord;
    });
    
    _nextWord();
  }

  void _showCompletionDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Study Session Complete! 🎉'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('You studied ${_words.length} words'),
            Text('Memorized: $_memorizedCount words'),
            const SizedBox(height: AppSpacing.m),
            LinearPercentIndicator(
              lineHeight: 20.0,
              percent: _words.isEmpty ? 0 : _memorizedCount / _words.length,
              backgroundColor: AppColors.divider.withOpacity(0.3),
              progressColor: AppColors.success,
              barRadius: const Radius.circular(10),
              animation: true,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.of(context).pop();
            },
            child: const Text('Finish'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              setState(() {
                _currentIndex = 0;
                _memorizedCount = 0;
              });
              _loadWords();
            },
            child: const Text('Study More'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (_words.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Study'),
          backgroundColor: AppColors.cardBackground,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.celebration,
                size: 80,
                color: AppColors.success,
              ),
              const SizedBox(height: AppSpacing.l),
              Text(
                'All words memorized!',
                style: AppTextStyles.headline2,
              ),
              const SizedBox(height: AppSpacing.s),
              Text(
                'Great job! You\'ve memorized all available words.',
                style: AppTextStyles.body2,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.l),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Go Back'),
              ),
            ],
          ),
        ),
      );
    }

    final word = _words[_currentIndex];
    final category = Categories.getByName(word.category);
    final progress = (_currentIndex + 1) / _words.length;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Study Mode'),
        backgroundColor: AppColors.cardBackground,
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: AppSpacing.m),
              child: Text(
                '${_currentIndex + 1} / ${_words.length}',
                style: AppTextStyles.body1.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Progress Bar
          LinearPercentIndicator(
            lineHeight: 4.0,
            percent: progress,
            backgroundColor: AppColors.divider.withOpacity(0.3),
            progressColor: AppColors.primary,
            animation: true,
          ),
          
          // Main Content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.m),
              child: Column(
                children: [
                  // Category Badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.m,
                      vertical: AppSpacing.s,
                    ),
                    decoration: BoxDecoration(
                      color: category.color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(AppRadius.circular),
                      border: Border.all(color: category.color.withOpacity(0.3)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(category.icon, color: category.color, size: 20),
                        const SizedBox(width: AppSpacing.s),
                        Text(
                          category.displayName,
                          style: AppTextStyles.body2.copyWith(
                            color: category.color,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.l),
                  
                  // Word Card
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _isFlipped = !_isFlipped;
                        });
                      },
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),
                        child: Container(
                          key: ValueKey(_isFlipped),
                          width: double.infinity,
                          padding: const EdgeInsets.all(AppSpacing.l),
                          decoration: BoxDecoration(
                            color: AppColors.cardBackground,
                            borderRadius: BorderRadius.circular(AppRadius.large),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              if (!_isFlipped) ...[
                                // Front side - English word
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      word.english,
                                      style: AppTextStyles.headline1.copyWith(
                                        fontSize: 36,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(width: AppSpacing.m),
                                    IconButton(
                                      icon: const Icon(Icons.volume_up),
                                      iconSize: 32,
                                      color: AppColors.primary,
                                      onPressed: () {
                                        _ttsService.speak(word.english);
                                      },
                                    ),
                                  ],
                                ),
                                if (word.pronunciation != null) ...[
                                  const SizedBox(height: AppSpacing.s),
                                  Text(
                                    '[${word.pronunciation}]',
                                    style: AppTextStyles.body1.copyWith(
                                      fontStyle: FontStyle.italic,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                                const SizedBox(height: AppSpacing.xl),
                                Icon(
                                  Icons.touch_app,
                                  color: AppColors.textSecondary.withOpacity(0.3),
                                  size: 32,
                                ),
                                Text(
                                  'Tap to reveal meaning',
                                  style: AppTextStyles.caption,
                                ),
                              ] else ...[
                                // Back side - Korean meaning and examples
                                Text(
                                  word.korean,
                                  style: AppTextStyles.headline2.copyWith(
                                    fontSize: 28,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: AppSpacing.l),
                                if (word.examples.isNotEmpty) ...[
                                  const Divider(),
                                  const SizedBox(height: AppSpacing.m),
                                  Text(
                                    'Examples:',
                                    style: AppTextStyles.body1.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: AppSpacing.m),
                                  ...List.generate(
                                    word.examples.length,
                                    (index) => Padding(
                                      padding: const EdgeInsets.only(bottom: AppSpacing.m),
                                      child: Column(
                                        children: [
                                          Text(
                                            word.examples[index],
                                            style: AppTextStyles.body1,
                                            textAlign: TextAlign.center,
                                          ),
                                          const SizedBox(height: AppSpacing.xs),
                                          Text(
                                            word.exampleTranslations[index],
                                            style: AppTextStyles.body2.copyWith(
                                              fontStyle: FontStyle.italic,
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.l),
                  
                  // Action Buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // Previous Button
                      IconButton(
                        onPressed: _currentIndex > 0 ? _previousWord : null,
                        icon: const Icon(Icons.arrow_back_ios),
                        iconSize: 32,
                        color: _currentIndex > 0 
                            ? AppColors.primary 
                            : AppColors.divider,
                      ),
                      
                      // Mark as Memorized
                      ElevatedButton.icon(
                        onPressed: word.isMemorized ? null : _markAsMemorized,
                        icon: Icon(
                          word.isMemorized ? Icons.check : Icons.star_outline,
                        ),
                        label: Text(
                          word.isMemorized ? 'Memorized' : 'Mark as Memorized',
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: word.isMemorized 
                              ? AppColors.success 
                              : AppColors.primary,
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.l,
                            vertical: AppSpacing.m,
                          ),
                        ),
                      ),
                      
                      // Next Button
                      IconButton(
                        onPressed: _nextWord,
                        icon: const Icon(Icons.arrow_forward_ios),
                        iconSize: 32,
                        color: AppColors.primary,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.m),
                  
                  // Skip Button
                  TextButton(
                    onPressed: _nextWord,
                    child: Text(
                      _currentIndex < _words.length - 1 ? 'Skip' : 'Finish',
                      style: AppTextStyles.body1.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}