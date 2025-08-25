import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';
import '../models/word.dart';
import '../models/category.dart';
import '../services/database_service.dart';
import '../services/preferences_service.dart';
import '../utils/constants.dart';

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});

  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen> {
  final DatabaseService _databaseService = DatabaseService();
  Map<String, int> _overallStats = {};
  Map<String, Map<String, int>> _categoryStats = {};
  List<Word> _recentWords = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadStatistics();
  }

  Future<void> _loadStatistics() async {
    setState(() => _isLoading = true);

    // Load overall statistics
    final stats = await _databaseService.getStatistics();
    
    // Load category-wise statistics
    final categoryStats = <String, Map<String, int>>{};
    for (var category in Categories.all) {
      final words = await _databaseService.getWordsByCategory(category.name);
      categoryStats[category.name] = {
        'total': words.length,
        'memorized': words.where((w) => w.isMemorized).length,
      };
    }

    // Load recent reviewed words
    final allWords = await _databaseService.getAllWords();
    allWords.sort((a, b) {
      if (a.lastReviewDate == null && b.lastReviewDate == null) return 0;
      if (a.lastReviewDate == null) return 1;
      if (b.lastReviewDate == null) return -1;
      return b.lastReviewDate!.compareTo(a.lastReviewDate!);
    });
    
    setState(() {
      _overallStats = stats;
      _categoryStats = categoryStats;
      _recentWords = allWords.take(10).toList();
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final studyStreak = PreferencesService.getStudyStreak();
    final lastStudyDate = PreferencesService.getLastStudyDate();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Statistics'),
        backgroundColor: AppColors.cardBackground,
      ),
      body: RefreshIndicator(
        onRefresh: _loadStatistics,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(AppSpacing.m),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Overall Progress Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.l),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.primary, AppColors.primaryDark],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(AppRadius.large),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.analytics_rounded,
                      color: Colors.white,
                      size: 48,
                    ),
                    const SizedBox(height: AppSpacing.m),
                    Text(
                      'Overall Progress',
                      style: AppTextStyles.headline3.copyWith(
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.l),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildStatItem(
                          '${_overallStats['total'] ?? 0}',
                          'Total Words',
                          Icons.list_alt_rounded,
                        ),
                        Container(
                          height: 40,
                          width: 1,
                          color: Colors.white24,
                        ),
                        _buildStatItem(
                          '${_overallStats['memorized'] ?? 0}',
                          'Memorized',
                          Icons.check_circle_rounded,
                        ),
                        Container(
                          height: 40,
                          width: 1,
                          color: Colors.white24,
                        ),
                        _buildStatItem(
                          '${((_overallStats['memorized'] ?? 0) * 100 / (_overallStats['total'] ?? 1)).toInt()}%',
                          'Complete',
                          Icons.pie_chart_rounded,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.l),

              // Study Streak Card
              Container(
                padding: const EdgeInsets.all(AppSpacing.m),
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(AppRadius.large),
                  border: Border.all(
                    color: studyStreak > 0 
                        ? Colors.orange.withOpacity(0.3)
                        : AppColors.divider.withOpacity(0.2),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.m),
                      decoration: BoxDecoration(
                        color: studyStreak > 0 
                            ? Colors.orange.withOpacity(0.1)
                            : AppColors.divider.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.local_fire_department_rounded,
                        color: studyStreak > 0 ? Colors.orange : AppColors.textSecondary,
                        size: 32,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.m),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Study Streak',
                            style: AppTextStyles.body2,
                          ),
                          Text(
                            studyStreak > 0 ? '$studyStreak days' : 'Start today!',
                            style: AppTextStyles.headline3.copyWith(
                              color: studyStreak > 0 ? Colors.orange : AppColors.textPrimary,
                            ),
                          ),
                          if (lastStudyDate != null)
                            Text(
                              'Last studied: ${_formatDate(lastStudyDate)}',
                              style: AppTextStyles.caption,
                            ),
                        ],
                      ),
                    ),
                    if (studyStreak > 0)
                      Text(
                        '🔥',
                        style: TextStyle(fontSize: 32),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.l),

              // Category Progress
              Text(
                'Category Progress',
                style: AppTextStyles.headline3,
              ),
              const SizedBox(height: AppSpacing.m),
              ...Categories.all.map((category) {
                final stats = _categoryStats[category.name];
                if (stats == null || stats['total'] == 0) return const SizedBox();
                
                final progress = stats['memorized']! / stats['total']!;
                
                return Container(
                  margin: const EdgeInsets.only(bottom: AppSpacing.s),
                  padding: const EdgeInsets.all(AppSpacing.m),
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(AppRadius.medium),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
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
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  category.displayName,
                                  style: AppTextStyles.body1.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  '${stats['memorized']} / ${stats['total']} words',
                                  style: AppTextStyles.caption,
                                ),
                              ],
                            ),
                          ),
                          Text(
                            '${(progress * 100).toInt()}%',
                            style: AppTextStyles.body1.copyWith(
                              fontWeight: FontWeight.bold,
                              color: category.color,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.s),
                      LinearPercentIndicator(
                        lineHeight: 8.0,
                        percent: progress,
                        backgroundColor: AppColors.divider.withOpacity(0.2),
                        progressColor: category.color,
                        barRadius: const Radius.circular(4),
                        padding: EdgeInsets.zero,
                        animation: true,
                      ),
                    ],
                  ),
                );
              }).toList(),
              const SizedBox(height: AppSpacing.l),

              // Recent Activity
              if (_recentWords.isNotEmpty) ...[
                Text(
                  'Recent Activity',
                  style: AppTextStyles.headline3,
                ),
                const SizedBox(height: AppSpacing.m),
                Container(
                  padding: const EdgeInsets.all(AppSpacing.m),
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(AppRadius.large),
                  ),
                  child: Column(
                    children: _recentWords.map((word) {
                      final category = Categories.getByName(word.category);
                      return Container(
                        padding: const EdgeInsets.symmetric(vertical: AppSpacing.s),
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: AppColors.divider.withOpacity(0.2),
                            ),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              category.icon,
                              color: category.color,
                              size: 20,
                            ),
                            const SizedBox(width: AppSpacing.s),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    word.english,
                                    style: AppTextStyles.body2.copyWith(
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  if (word.lastReviewDate != null)
                                    Text(
                                      _formatDate(word.lastReviewDate!),
                                      style: AppTextStyles.caption,
                                    ),
                                ],
                              ),
                            ),
                            if (word.isMemorized)
                              const Icon(
                                Icons.check_circle,
                                color: AppColors.success,
                                size: 20,
                              ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
              const SizedBox(height: AppSpacing.xxl),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem(String value, String label, IconData icon) {
    return Column(
      children: [
        Icon(
          icon,
          color: Colors.white70,
          size: 24,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          value,
          style: AppTextStyles.headline2.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: AppTextStyles.caption.copyWith(
            color: Colors.white70,
          ),
        ),
      ],
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);
    
    if (difference.inDays == 0) {
      if (difference.inHours == 0) {
        if (difference.inMinutes == 0) {
          return 'Just now';
        }
        return '${difference.inMinutes} min ago';
      }
      return '${difference.inHours} hours ago';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}