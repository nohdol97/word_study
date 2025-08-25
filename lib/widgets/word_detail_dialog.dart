import 'package:flutter/material.dart';
import '../models/word.dart';
import '../models/category.dart';
import '../services/tts_service.dart';
import '../utils/constants.dart';

class WordDetailDialog extends StatelessWidget {
  final Word word;
  final TTSService _ttsService = TTSService();

  WordDetailDialog({super.key, required this.word});

  @override
  Widget build(BuildContext context) {
    final category = Categories.getByName(word.category);
    
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.large),
      ),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 400),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.l),
                decoration: BoxDecoration(
                  color: category.color.withOpacity(0.1),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(AppRadius.large),
                    topRight: Radius.circular(AppRadius.large),
                  ),
                ),
                child: Column(
                  children: [
                    Icon(
                      category.icon,
                      color: category.color,
                      size: 40,
                    ),
                    const SizedBox(height: AppSpacing.s),
                    Text(
                      category.displayName,
                      style: AppTextStyles.caption.copyWith(
                        color: category.color,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              
              // Content
              Padding(
                padding: const EdgeInsets.all(AppSpacing.l),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // English Word
                    Center(
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                word.english,
                                style: AppTextStyles.headline1.copyWith(
                                  fontSize: 28,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(width: AppSpacing.s),
                              IconButton(
                                icon: const Icon(Icons.volume_up),
                                color: AppColors.primary,
                                onPressed: () {
                                  _ttsService.speak(word.english);
                                },
                              ),
                            ],
                          ),
                          if (word.pronunciation != null) ...[
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              '[${word.pronunciation}]',
                              style: AppTextStyles.body1.copyWith(
                                fontStyle: FontStyle.italic,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.m),
                    
                    // Korean Meaning
                    Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.m,
                          vertical: AppSpacing.s,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(AppRadius.medium),
                        ),
                        child: Text(
                          word.korean,
                          style: AppTextStyles.body1.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    
                    if (word.examples.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.l),
                      const Divider(),
                      const SizedBox(height: AppSpacing.m),
                      
                      // Examples
                      Text(
                        'Examples',
                        style: AppTextStyles.body1.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.m),
                      
                      ...List.generate(
                        word.examples.length,
                        (index) => Container(
                          margin: const EdgeInsets.only(bottom: AppSpacing.m),
                          padding: const EdgeInsets.all(AppSpacing.m),
                          decoration: BoxDecoration(
                            color: AppColors.background,
                            borderRadius: BorderRadius.circular(AppRadius.medium),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 24,
                                    height: 24,
                                    decoration: BoxDecoration(
                                      color: AppColors.primary.withOpacity(0.2),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Center(
                                      child: Text(
                                        '${index + 1}',
                                        style: AppTextStyles.caption.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: AppColors.primary,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: AppSpacing.s),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        RichText(
                                          text: TextSpan(
                                            style: AppTextStyles.body1,
                                            children: _highlightWord(
                                              word.examples[index],
                                              word.english,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: AppSpacing.xs),
                                        Text(
                                          word.exampleTranslations[index],
                                          style: AppTextStyles.body2.copyWith(
                                            fontStyle: FontStyle.italic,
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
                      ),
                    ],
                    
                    // Statistics
                    const SizedBox(height: AppSpacing.m),
                    const Divider(),
                    const SizedBox(height: AppSpacing.m),
                    
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildStatItem(
                          Icons.visibility,
                          'Review Count',
                          word.reviewCount.toString(),
                        ),
                        _buildStatItem(
                          Icons.signal_cellular_alt,
                          'Difficulty',
                          _getDifficultyText(word.difficulty),
                        ),
                        _buildStatItem(
                          word.isMemorized ? Icons.check_circle : Icons.circle_outlined,
                          'Status',
                          word.isMemorized ? 'Memorized' : 'Learning',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              
              // Actions
              Padding(
                padding: const EdgeInsets.all(AppSpacing.m),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Close'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<TextSpan> _highlightWord(String text, String word) {
    final List<TextSpan> spans = [];
    final lowerText = text.toLowerCase();
    final lowerWord = word.toLowerCase();
    
    int start = 0;
    int index = lowerText.indexOf(lowerWord);
    
    while (index != -1) {
      // Add text before the word
      if (index > start) {
        spans.add(TextSpan(text: text.substring(start, index)));
      }
      
      // Add highlighted word
      spans.add(TextSpan(
        text: text.substring(index, index + word.length),
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: AppColors.primary,
          backgroundColor: AppColors.primary.withOpacity(0.1),
        ),
      ));
      
      start = index + word.length;
      index = lowerText.indexOf(lowerWord, start);
    }
    
    // Add remaining text
    if (start < text.length) {
      spans.add(TextSpan(text: text.substring(start)));
    }
    
    return spans;
  }

  Widget _buildStatItem(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(
          icon,
          color: AppColors.textSecondary,
          size: 20,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          value,
          style: AppTextStyles.body1.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: AppTextStyles.caption,
        ),
      ],
    );
  }

  String _getDifficultyText(int difficulty) {
    switch (difficulty) {
      case 1:
        return 'Easy';
      case 2:
        return 'Basic';
      case 3:
        return 'Medium';
      case 4:
        return 'Hard';
      case 5:
        return 'Expert';
      default:
        return 'Medium';
    }
  }
}