import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService {
  static const String _keyDailyGoal = 'daily_goal';
  static const String _keyStudyStreak = 'study_streak';
  static const String _keyLastStudyDate = 'last_study_date';
  static const String _keyTestWordCount = 'test_word_count';
  static const String _keyDarkMode = 'dark_mode';
  
  static late SharedPreferences _prefs;
  
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }
  
  // Daily Goal
  static int getDailyGoal() {
    return _prefs.getInt(_keyDailyGoal) ?? 20;
  }
  
  static Future<void> setDailyGoal(int goal) async {
    await _prefs.setInt(_keyDailyGoal, goal);
  }
  
  // Study Streak
  static int getStudyStreak() {
    return _prefs.getInt(_keyStudyStreak) ?? 0;
  }
  
  static Future<void> setStudyStreak(int streak) async {
    await _prefs.setInt(_keyStudyStreak, streak);
  }
  
  // Last Study Date
  static DateTime? getLastStudyDate() {
    final dateString = _prefs.getString(_keyLastStudyDate);
    if (dateString != null) {
      return DateTime.parse(dateString);
    }
    return null;
  }
  
  static Future<void> setLastStudyDate(DateTime date) async {
    await _prefs.setString(_keyLastStudyDate, date.toIso8601String());
  }
  
  // Test Word Count
  static int getTestWordCount() {
    return _prefs.getInt(_keyTestWordCount) ?? 10;
  }
  
  static Future<void> setTestWordCount(int count) async {
    await _prefs.setInt(_keyTestWordCount, count);
  }
  
  // Dark Mode
  static bool getDarkMode() {
    return _prefs.getBool(_keyDarkMode) ?? false;
  }
  
  static Future<void> setDarkMode(bool isDark) async {
    await _prefs.setBool(_keyDarkMode, isDark);
  }
  
  // Update study streak
  static Future<void> updateStudyStreak() async {
    final lastDate = getLastStudyDate();
    final today = DateTime.now();
    final todayDate = DateTime(today.year, today.month, today.day);
    
    if (lastDate != null) {
      final lastDateOnly = DateTime(lastDate.year, lastDate.month, lastDate.day);
      final difference = todayDate.difference(lastDateOnly).inDays;
      
      if (difference == 0) {
        // Already studied today
        return;
      } else if (difference == 1) {
        // Consecutive day
        await setStudyStreak(getStudyStreak() + 1);
      } else {
        // Streak broken
        await setStudyStreak(1);
      }
    } else {
      // First time studying
      await setStudyStreak(1);
    }
    
    await setLastStudyDate(today);
  }
}