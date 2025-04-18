import 'dart:async';
import 'package:flutter/material.dart';
import '../models/pomodoro_stats.dart';
import '../services/preferences_service.dart';
import '../utils/constants.dart';

enum TimerStatus { initial, running, paused, completed }
enum TimerType { focus, shortBreak, longBreak }

class PomodoroProvider extends ChangeNotifier {
  final PreferencesService _prefsService = PreferencesService();

  // Timer properties
  late Timer _timer;
  TimerStatus _status = TimerStatus.initial;
  TimerType _timerType = TimerType.focus;
  int _sessionCount = 0;

  // Duration settings
  late int _focusDuration;
  late int _breakDuration;
  late int _longBreakDuration;

  // Current timer values
  late int _totalSeconds;
  int _elapsedSeconds = 0;

  // App settings
  late bool _enableLongBreak;
  late bool _autoStartBreaks;
  late bool _autoStartFocus;
  late bool _enableSound;
  late bool _enableVibration;

  // Statistics
  late PomodoroStats _stats;

  // Getters
  TimerStatus get status => _status;
  TimerType get timerType => _timerType;
  int get focusDuration => _focusDuration;
  int get breakDuration => _breakDuration;
  int get longBreakDuration => _longBreakDuration;
  int get totalSeconds => _totalSeconds;
  int get elapsedSeconds => _elapsedSeconds;
  int get remainingSeconds => _totalSeconds - _elapsedSeconds;
  double get progress => _elapsedSeconds / _totalSeconds;
  int get sessionCount => _sessionCount;
  bool get enableLongBreak => _enableLongBreak;
  bool get autoStartBreaks => _autoStartBreaks;
  bool get autoStartFocus => _autoStartFocus;
  bool get enableSound => _enableSound;
  bool get enableVibration => _enableVibration;
  PomodoroStats get stats => _stats;

  // Initialize provider
  Future<void> initialize() async {
    await _prefsService.init();
    _loadSettings();
    _resetTimer();
  }

  // Load settings from SharedPreferences
  void _loadSettings() {
    _focusDuration = _prefsService.getFocusDuration();
    _breakDuration = _prefsService.getBreakDuration();
    _longBreakDuration = _prefsService.getLongBreakDuration();
    _enableLongBreak = _prefsService.getEnableLongBreak();
    _autoStartBreaks = _prefsService.getAutoStartBreaks();
    _autoStartFocus = _prefsService.getAutoStartFocus();
    _enableSound = _prefsService.getEnableSound();
    _enableVibration = _prefsService.getEnableVibration();
    _stats = _prefsService.getStats();
    _stats.checkAndResetDaily();
    notifyListeners();
  }

  // Save settings to SharedPreferences
  Future<void> updateSettings({
    int? focusDuration,
    int? breakDuration,
    int? longBreakDuration,
    bool? enableLongBreak,
    bool? autoStartBreaks,
    bool? autoStartFocus,
    bool? enableSound,
    bool? enableVibration,
  }) async {
    if (focusDuration != null) {
      _focusDuration = focusDuration;
      await _prefsService.saveFocusDuration(focusDuration);
    }

    if (breakDuration != null) {
      _breakDuration = breakDuration;
      await _prefsService.saveBreakDuration(breakDuration);
    }

    if (longBreakDuration != null) {
      _longBreakDuration = longBreakDuration;
      await _prefsService.saveLongBreakDuration(longBreakDuration);
    }

    if (enableLongBreak != null) {
      _enableLongBreak = enableLongBreak;
      await _prefsService.saveEnableLongBreak(enableLongBreak);
    }

    if (autoStartBreaks != null) {
      _autoStartBreaks = autoStartBreaks;
      await _prefsService.saveAutoStartBreaks(autoStartBreaks);
    }

    if (autoStartFocus != null) {
      _autoStartFocus = autoStartFocus;
      await _prefsService.saveAutoStartFocus(autoStartFocus);
    }

    if (enableSound != null) {
      _enableSound = enableSound;
      await _prefsService.saveEnableSound(enableSound);
    }

    if (enableVibration != null) {
      _enableVibration = enableVibration;
      await _prefsService.saveEnableVibration(enableVibration);
    }

    // Reset timer if it's in initial state
    if (_status == TimerStatus.initial) {
      _resetTimer();
    }

    notifyListeners();
  }

  // Reset timer to initial state
  void _resetTimer() {
    if (_timerType == TimerType.focus) {
      _totalSeconds = _focusDuration * 60;
    } else if (_timerType == TimerType.shortBreak) {
      _totalSeconds = _breakDuration * 60;
    } else {
      _totalSeconds = _longBreakDuration * 60;
    }

    _elapsedSeconds = 0;
    _status = TimerStatus.initial;
    notifyListeners();
  }

  // Start timer
  void startTimer() {
    if (_status == TimerStatus.running) return;

    _status = TimerStatus.running;
    _timer = Timer.periodic(Duration(seconds: 1), _onTick);
    notifyListeners();
  }

  // Pause timer
  void pauseTimer() {
    if (_status != TimerStatus.running) return;

    _timer.cancel();
    _status = TimerStatus.paused;
    notifyListeners();
  }

  // Reset current timer
  void resetCurrentTimer() {
    if (_status == TimerStatus.running) {
      _timer.cancel();
    }
    _resetTimer();
  }

  // Timer tick callback
  void _onTick(Timer timer) {
    _elapsedSeconds++;

    // Check if timer completed
    if (_elapsedSeconds >= _totalSeconds) {
      _timer.cancel();
      _status = TimerStatus.completed;
      _handleTimerCompleted();
    }

    notifyListeners();
  }

  // Handle timer completion
  void _handleTimerCompleted() {
    // Play sound/vibration if enabled
    if (_enableSound) {
      // Play sound - would need to add audio package
      // For now just a placeholder
      print('Playing completion sound');
    }

    if (_enableVibration) {
      // Vibrate - would need to add vibration package
      // For now just a placeholder
      print('Vibrating on completion');
    }

    // Update stats if focus session completed
    if (_timerType == TimerType.focus) {
      _sessionCount++;
      _stats.addSession(_focusDuration);
      _prefsService.saveStats(_stats);
    }

    // Determine next timer type
    _switchToNextTimer();
  }

  // Switch to next timer type (focus/break)
  void _switchToNextTimer() {
    if (_timerType == TimerType.focus) {
      // After focus, switch to break
      if (_enableLongBreak && _sessionCount % AppConstants.sessionsBeforeLongBreak == 0) {
        _timerType = TimerType.longBreak;
      } else {
        _timerType = TimerType.shortBreak;
      }

      // Auto-start break if enabled
      if (_autoStartBreaks) {
        _resetTimer();
        startTimer();
      } else {
        _resetTimer();
      }
    } else {
      // After break, switch to focus
      _timerType = TimerType.focus;

      // Auto-start focus if enabled
      if (_autoStartFocus) {
        _resetTimer();
        startTimer();
      } else {
        _resetTimer();
      }
    }
  }

  // Manually switch timer type
  void switchTimerType(TimerType type) {
    if (_status == TimerStatus.running) {
      _timer.cancel();
    }

    _timerType = type;
    _resetTimer();
    notifyListeners();
  }

  @override
  void dispose() {
    if (_status == TimerStatus.running) {
      _timer.cancel();
    }
    super.dispose();
  }

  // Get formatted time string
  String getTimeString() {
    final minutes = (remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (remainingSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  // Get color based on current timer type
  Color getTimerColor(BuildContext context) {
    switch (_timerType) {
      case TimerType.focus:
        return Theme.of(context).primaryColor;
      case TimerType.shortBreak:
      case TimerType.longBreak:
        return Colors.green;
    }
  }

  // Get title based on current timer type
  String getTimerTitle() {
    switch (_timerType) {
      case TimerType.focus:
        return 'Focus Time';
      case TimerType.shortBreak:
        return 'Short Break';
      case TimerType.longBreak:
        return 'Long Break';
    }
  }
}