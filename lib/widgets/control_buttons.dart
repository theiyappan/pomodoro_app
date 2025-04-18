import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/pomodoro_provider.dart';

class ControlButtons extends StatelessWidget {
  const ControlButtons({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<PomodoroProvider>(
      builder: (context, provider, _) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Timer type switcher
            _buildTimerTypeButton(
              context: context,
              provider: provider,
              type: TimerType.focus,
              label: 'Focus',
            ),
            const SizedBox(width: 12),
            _buildTimerTypeButton(
              context: context,
              provider: provider,
              type: TimerType.shortBreak,
              label: 'Break',
            ),
            if (provider.enableLongBreak) ...[
              const SizedBox(width: 12),
              _buildTimerTypeButton(
                context: context,
                provider: provider,
                type: TimerType.longBreak,
                label: 'Long',
              ),
            ],
            const SizedBox(width: 24),

            // Play/Pause button
            _buildPlayPauseButton(context, provider),
            const SizedBox(width: 16),

            // Reset button
            _buildResetButton(context, provider),
          ],
        );
      },
    );
  }

  Widget _buildTimerTypeButton({
    required BuildContext context,
    required PomodoroProvider provider,
    required TimerType type,
    required String label,
  }) {
    final isActive = provider.timerType == type;

    return ElevatedButton(
      onPressed: () => provider.switchTimerType(type),
      style: ElevatedButton.styleFrom(
        backgroundColor: isActive
            ? provider.getTimerColor(context)
            : Theme.of(context).cardColor,
        foregroundColor: isActive
            ? Colors.white
            : Theme.of(context).textTheme.bodyMedium?.color,
        elevation: isActive ? 2 : 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: isActive
                ? Colors.transparent
                : Theme.of(context).dividerColor,
          ),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),
      ),
      child: Text(label),
    );
  }

  Widget _buildPlayPauseButton(BuildContext context, PomodoroProvider provider) {
    final bool isRunning = provider.status == TimerStatus.running;

    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: provider.getTimerColor(context),
        boxShadow: [
          BoxShadow(
            color: provider.getTimerColor(context).withOpacity(0.3),
            spreadRadius: 1,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: IconButton(
        icon: Icon(
          isRunning ? Icons.pause : Icons.play_arrow,
          color: Colors.white,
          size: 28,
        ),
        onPressed: () {
          if (isRunning) {
            provider.pauseTimer();
          } else {
            provider.startTimer();
          }
        },
        padding: const EdgeInsets.all(12),
        iconSize: 28,
      ),
    );
  }

  Widget _buildResetButton(BuildContext context, PomodoroProvider provider) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Theme.of(context).cardColor,
        border: Border.all(
          color: Theme.of(context).dividerColor,
        ),
      ),
      child: IconButton(
        icon: Icon(
          Icons.refresh,
          color: Theme.of(context).textTheme.bodyMedium?.color,
          size: 24,
        ),
        onPressed: () => provider.resetCurrentTimer(),
        padding: const EdgeInsets.all(12),
        iconSize: 24,
      ),
    );
  }
}
