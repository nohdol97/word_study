import 'package:flutter/material.dart';
import '../services/preferences_service.dart';
import '../services/database_service.dart';
import '../utils/constants.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final DatabaseService _databaseService = DatabaseService();
  int _dailyGoal = 20;
  int _testWordCount = 10;
  bool _darkMode = false;
  Map<String, int> _statistics = {};
  
  @override
  void initState() {
    super.initState();
    _loadSettings();
    _loadStatistics();
  }

  void _loadSettings() {
    setState(() {
      _dailyGoal = PreferencesService.getDailyGoal();
      _testWordCount = PreferencesService.getTestWordCount();
      _darkMode = PreferencesService.getDarkMode();
    });
  }

  Future<void> _loadStatistics() async {
    final stats = await _databaseService.getStatistics();
    setState(() {
      _statistics = stats;
    });
  }

  Future<void> _resetProgress() async {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset Progress?'),
        content: const Text(
          'This will mark all words as unmemorized. Your words will not be deleted.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              // Reset all words to unmemorized
              final words = await _databaseService.getAllWords();
              for (var word in words) {
                await _databaseService.updateWord(
                  word.copyWith(
                    isMemorized: false,
                    reviewCount: 0,
                    lastReviewDate: null,
                  ),
                );
              }
              
              // Reset streak
              await PreferencesService.setStudyStreak(0);
              
              if (mounted) {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Progress reset successfully'),
                    backgroundColor: AppColors.success,
                  ),
                );
                _loadStatistics();
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
            ),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final studyStreak = PreferencesService.getStudyStreak();
    
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: AppColors.cardBackground,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Study Settings
            _buildSectionHeader('Study Settings'),
            _buildSettingCard(
              children: [
                _buildSliderSetting(
                  'Daily Goal',
                  'Words to study per day',
                  _dailyGoal,
                  5,
                  50,
                  (value) async {
                    setState(() => _dailyGoal = value.round());
                    await PreferencesService.setDailyGoal(value.round());
                  },
                ),
                const Divider(),
                _buildSliderSetting(
                  'Test Word Count',
                  'Number of words per test',
                  _testWordCount,
                  5,
                  30,
                  (value) async {
                    setState(() => _testWordCount = value.round());
                    await PreferencesService.setTestWordCount(value.round());
                  },
                ),
              ],
            ),
            
            // Statistics
            _buildSectionHeader('Statistics'),
            _buildSettingCard(
              children: [
                _buildStatisticItem(
                  'Study Streak',
                  '$studyStreak days',
                  Icons.local_fire_department,
                  studyStreak > 0 ? Colors.orange : AppColors.textSecondary,
                ),
                const Divider(),
                _buildStatisticItem(
                  'Total Words',
                  '${_statistics['total'] ?? 0}',
                  Icons.list,
                  AppColors.primary,
                ),
                const Divider(),
                _buildStatisticItem(
                  'Memorized',
                  '${_statistics['memorized'] ?? 0}',
                  Icons.check_circle,
                  AppColors.success,
                ),
                const Divider(),
                _buildStatisticItem(
                  'Remaining',
                  '${_statistics['remaining'] ?? 0}',
                  Icons.pending,
                  AppColors.warning,
                ),
              ],
            ),
            
            // App Settings
            _buildSectionHeader('App Settings'),
            _buildSettingCard(
              children: [
                ListTile(
                  leading: const Icon(Icons.dark_mode),
                  title: const Text('Dark Mode'),
                  subtitle: const Text('Coming soon'),
                  trailing: Switch(
                    value: _darkMode,
                    onChanged: null, // Disabled for now
                  ),
                ),
              ],
            ),
            
            // Data Management
            _buildSectionHeader('Data Management'),
            _buildSettingCard(
              children: [
                ListTile(
                  leading: const Icon(Icons.refresh, color: AppColors.warning),
                  title: const Text('Reset Progress'),
                  subtitle: const Text('Mark all words as unmemorized'),
                  onTap: _resetProgress,
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                ),
              ],
            ),
            
            // About
            _buildSectionHeader('About'),
            _buildSettingCard(
              children: [
                const ListTile(
                  leading: Icon(Icons.info_outline),
                  title: Text('Version'),
                  subtitle: Text('1.0.0 (MVP)'),
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.code),
                  title: const Text('Developer'),
                  subtitle: const Text('Built with Flutter'),
                  onTap: () {
                    showAboutDialog(
                      context: context,
                      applicationName: 'Word Study',
                      applicationVersion: '1.0.0',
                      applicationLegalese: '© 2025 Word Study App',
                      children: const [
                        Text('\nA simple and effective app for learning conversational English vocabulary.'),
                      ],
                    );
                  },
                ),
              ],
            ),
            
            const SizedBox(height: AppSpacing.xxl),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.m,
        AppSpacing.l,
        AppSpacing.m,
        AppSpacing.s,
      ),
      child: Text(
        title,
        style: AppTextStyles.body2.copyWith(
          fontWeight: FontWeight.w500,
          color: AppColors.primary,
        ),
      ),
    );
  }

  Widget _buildSettingCard({required List<Widget> children}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppSpacing.m),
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
      child: Column(children: children),
    );
  }

  Widget _buildSliderSetting(
    String title,
    String subtitle,
    int value,
    double min,
    double max,
    ValueChanged<double> onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.m),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTextStyles.body1),
                  Text(subtitle, style: AppTextStyles.caption),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.m,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppRadius.circular),
                ),
                child: Text(
                  value.toString(),
                  style: AppTextStyles.body1.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
          Slider(
            value: value.toDouble(),
            min: min,
            max: max,
            divisions: (max - min).toInt(),
            label: value.toString(),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  Widget _buildStatisticItem(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(title),
      trailing: Text(
        value,
        style: AppTextStyles.body1.copyWith(
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }
}