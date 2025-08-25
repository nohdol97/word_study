import 'package:flutter/material.dart';
import 'dart:math';
import '../models/word.dart';
import '../services/database_service.dart';
import '../services/preferences_service.dart';
import '../utils/constants.dart';

class TestScreen extends StatefulWidget {
  const TestScreen({super.key});

  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {
  final DatabaseService _databaseService = DatabaseService();
  List<Word> _testWords = [];
  List<Word> _allWords = [];
  int _currentIndex = 0;
  int _correctAnswers = 0;
  int _selectedOption = -1;
  bool _showResult = false;
  bool _isLoading = true;
  int _testWordCount = 10;
  List<String> _options = [];
  
  @override
  void initState() {
    super.initState();
    _testWordCount = PreferencesService.getTestWordCount();
    _startNewTest();
  }

  Future<void> _startNewTest() async {
    setState(() => _isLoading = true);
    
    _allWords = await _databaseService.getAllWords();
    
    if (_allWords.length < 4) {
      setState(() => _isLoading = false);
      _showNotEnoughWordsDialog();
      return;
    }
    
    // Get random words for test
    _testWords = await _databaseService.getRandomWords(
      min(_testWordCount, _allWords.length),
      unmemorizedOnly: false,
    );
    
    setState(() {
      _currentIndex = 0;
      _correctAnswers = 0;
      _selectedOption = -1;
      _showResult = false;
      _isLoading = false;
    });
    
    _generateOptions();
  }

  void _generateOptions() {
    if (_testWords.isEmpty) return;
    
    final currentWord = _testWords[_currentIndex];
    
    // Create options list with correct answer
    _options = [currentWord.korean];
    
    // Add 3 random wrong answers
    final otherWords = _allWords
        .where((w) => w.id != currentWord.id)
        .toList()
        ..shuffle();
    
    for (int i = 0; i < 3 && i < otherWords.length; i++) {
      _options.add(otherWords[i].korean);
    }
    
    // Shuffle options
    _options.shuffle();
  }

  void _checkAnswer(int selectedIndex) {
    if (_showResult) return;
    
    setState(() {
      _selectedOption = selectedIndex;
      _showResult = true;
      
      final correctAnswer = _testWords[_currentIndex].korean;
      if (_options[selectedIndex] == correctAnswer) {
        _correctAnswers++;
      }
    });
    
    // Auto proceed after 1.5 seconds
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        _nextQuestion();
      }
    });
  }

  void _nextQuestion() {
    if (_currentIndex < _testWords.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedOption = -1;
        _showResult = false;
      });
      _generateOptions();
    } else {
      _showTestResult();
    }
  }

  void _showTestResult() {
    final percentage = (_correctAnswers / _testWords.length * 100).round();
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text(
          percentage >= 80 
              ? 'Excellent! 🎉' 
              : percentage >= 60 
                  ? 'Good Job! 👍' 
                  : 'Keep Practicing! 💪',
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '$_correctAnswers / ${_testWords.length}',
              style: AppTextStyles.headline1.copyWith(
                color: percentage >= 80 
                    ? AppColors.success 
                    : percentage >= 60 
                        ? AppColors.warning 
                        : AppColors.error,
              ),
            ),
            const SizedBox(height: AppSpacing.s),
            Text(
              'Score: $percentage%',
              style: AppTextStyles.body1,
            ),
            const SizedBox(height: AppSpacing.m),
            if (percentage < 100) ...[
              Text(
                'Review the words you missed:',
                style: AppTextStyles.body2,
              ),
              const SizedBox(height: AppSpacing.s),
              ...getMissedWords().map((word) => Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
                child: Text(
                  '• ${word.english} - ${word.korean}',
                  style: AppTextStyles.caption,
                ),
              )),
            ],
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
              _startNewTest();
            },
            child: const Text('New Test'),
          ),
        ],
      ),
    );
  }

  List<Word> getMissedWords() {
    // This is a simplified version - in a real app you'd track which words were answered incorrectly
    return [];
  }

  void _showNotEnoughWordsDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Not Enough Words'),
        content: const Text('You need at least 4 words to start a test.'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.of(context).pop();
            },
            child: const Text('OK'),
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

    if (_testWords.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Test'),
          backgroundColor: AppColors.cardBackground,
        ),
        body: const Center(
          child: Text('No words available for testing'),
        ),
      );
    }

    final currentWord = _testWords[_currentIndex];
    final progress = (_currentIndex + 1) / _testWords.length;
    
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Test Mode'),
        backgroundColor: AppColors.cardBackground,
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: AppSpacing.m),
              child: Text(
                'Question ${_currentIndex + 1} / ${_testWords.length}',
                style: AppTextStyles.body1.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Progress Bar
          LinearProgressIndicator(
            value: progress,
            backgroundColor: AppColors.divider.withOpacity(0.3),
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
          ),
          
          // Main Content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.m),
              child: Column(
                children: [
                  const SizedBox(height: AppSpacing.xl),
                  
                  // Question Card
                  Container(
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
                      children: [
                        Text(
                          'What does this word mean?',
                          style: AppTextStyles.body1.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.l),
                        Text(
                          currentWord.english,
                          style: AppTextStyles.headline1.copyWith(
                            fontSize: 32,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        if (currentWord.pronunciation != null) ...[
                          const SizedBox(height: AppSpacing.s),
                          Text(
                            '[${currentWord.pronunciation}]',
                            style: AppTextStyles.body1.copyWith(
                              fontStyle: FontStyle.italic,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  
                  // Options
                  Expanded(
                    child: ListView.builder(
                      itemCount: _options.length,
                      itemBuilder: (context, index) {
                        final isSelected = _selectedOption == index;
                        final isCorrect = _showResult && 
                            _options[index] == currentWord.korean;
                        final isWrong = _showResult && 
                            isSelected && 
                            _options[index] != currentWord.korean;
                        
                        return Padding(
                          padding: const EdgeInsets.only(bottom: AppSpacing.m),
                          child: InkWell(
                            onTap: () => _checkAnswer(index),
                            borderRadius: BorderRadius.circular(AppRadius.medium),
                            child: Container(
                              padding: const EdgeInsets.all(AppSpacing.m),
                              decoration: BoxDecoration(
                                color: isCorrect
                                    ? AppColors.success.withOpacity(0.1)
                                    : isWrong
                                        ? AppColors.error.withOpacity(0.1)
                                        : isSelected
                                            ? AppColors.primary.withOpacity(0.1)
                                            : AppColors.cardBackground,
                                borderRadius: BorderRadius.circular(AppRadius.medium),
                                border: Border.all(
                                  color: isCorrect
                                      ? AppColors.success
                                      : isWrong
                                          ? AppColors.error
                                          : isSelected
                                              ? AppColors.primary
                                              : AppColors.divider,
                                  width: isSelected || isCorrect || isWrong ? 2 : 1,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 40,
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: isCorrect
                                          ? AppColors.success
                                          : isWrong
                                              ? AppColors.error
                                              : isSelected
                                                  ? AppColors.primary
                                                  : AppColors.divider.withOpacity(0.3),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Center(
                                      child: _showResult
                                          ? Icon(
                                              isCorrect
                                                  ? Icons.check
                                                  : isWrong
                                                      ? Icons.close
                                                      : Icons.circle_outlined,
                                              color: Colors.white,
                                              size: 20,
                                            )
                                          : Text(
                                              String.fromCharCode(65 + index),
                                              style: AppTextStyles.body1.copyWith(
                                                fontWeight: FontWeight.bold,
                                                color: isSelected 
                                                    ? Colors.white 
                                                    : AppColors.textSecondary,
                                              ),
                                            ),
                                    ),
                                  ),
                                  const SizedBox(width: AppSpacing.m),
                                  Expanded(
                                    child: Text(
                                      _options[index],
                                      style: AppTextStyles.body1.copyWith(
                                        fontWeight: isSelected || isCorrect 
                                            ? FontWeight.bold 
                                            : FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  
                  // Skip Button
                  if (!_showResult)
                    TextButton(
                      onPressed: _nextQuestion,
                      child: Text(
                        'Skip',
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