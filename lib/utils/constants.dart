class AppConstants {
  // Default timer durations in minutes
  static const int defaultFocusDuration = 25;
  static const int defaultBreakDuration = 5;
  static const int defaultLongBreakDuration = 15;
  static const int sessionsBeforeLongBreak = 4;

  // Shared preferences keys
  static const String prefKeyFocusDuration = 'focus_duration';
  static const String prefKeyBreakDuration = 'break_duration';
  static const String prefKeyLongBreakDuration = 'long_break_duration';
  static const String prefKeyDarkMode = 'dark_mode';
  static const String prefKeyTotalSessions = 'total_sessions';
  static const String prefKeyTotalMinutes = 'total_minutes';
  static const String prefKeyLastSessionDate = 'last_session_date';
  static const String prefKeyDailySessions = 'daily_sessions';
  static const String prefKeyDailyMinutes = 'daily_minutes';
  static const String prefKeyEnableLongBreak = 'enable_long_break';
  static const String prefKeyAutoStartBreaks = 'auto_start_breaks';
  static const String prefKeyAutoStartFocus = 'auto_start_focus';
  static const String prefKeyEnableSound = 'enable_sound';
  static const String prefKeyEnableVibration = 'enable_vibration';
}

// lib/models/pomodoro_stats.dart
class PomodoroStats {
  int totalSessions;
  int totalMinutes;
  int dailySessions;
  int dailyMinutes;
  DateTime lastSessionDate;

  PomodoroStats({
    this.totalSessions = 0,
    this.totalMinutes = 0,
    this.dailySessions = 0,
    this.dailyMinutes = 0,
    DateTime? lastSessionDate,
  }) : lastSessionDate = lastSessionDate ?? DateTime.now();

  // Check if we need to reset daily stats
  void checkAndResetDaily() {
    final now = DateTime.now();
    if (lastSessionDate.day != now.day ||
        lastSessionDate.month != now.month ||
        lastSessionDate.year != now.year) {
      dailySessions = 0;
      dailyMinutes = 0;
      lastSessionDate = now;
    }
  }

  // Add a completed session
  void addSession(int minutes) {
    checkAndResetDaily();
    totalSessions++;
    totalMinutes += minutes;
    dailySessions++;
    dailyMinutes += minutes;
    lastSessionDate = DateTime.now();
  }

  // Convert to/from JSON for persistence
  Map<String, dynamic> toJson() {
    return {
      'totalSessions': totalSessions,
      'totalMinutes': totalMinutes,
      'dailySessions': dailySessions,
      'dailyMinutes': dailyMinutes,
      'lastSessionDate': lastSessionDate.toIso8601String(),
    };
  }

  factory PomodoroStats.fromJson(Map<String, dynamic> json) {
    return PomodoroStats(
      totalSessions: json['totalSessions'] ?? 0,
      totalMinutes: json['totalMinutes'] ?? 0,
      dailySessions: json['dailySessions'] ?? 0,
      dailyMinutes: json['dailyMinutes'] ?? 0,
      lastSessionDate: json['lastSessionDate'] != null
          ? DateTime.parse(json['lastSessionDate'])
          : DateTime.now(),
    );
  }
}