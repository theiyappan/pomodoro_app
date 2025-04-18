import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/pomodoro_provider.dart';
import '../widgets/circular_timer.dart';
import '../widgets/control_buttons.dart';
import '../widgets/stats_card.dart';
import 'settings_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Pomodoro Timer',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsScreen()),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),

              // Timer display
              Center(child: const CircularTimer()),

              const SizedBox(height: 40),

              // Control buttons
              const ControlButtons(),

              const SizedBox(height: 40),

              // Stats card
              const StatsCard(),

              const SizedBox(height: 20),

              // Motivational quote
              _buildMotivationalCard(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMotivationalCard(BuildContext context) {
    // List of motivational quotes
    final quotes = [
      'Focus on being productive instead of busy.',
      'The way to get started is to quit talking and begin doing.',
      'Its not about time, its about focus.',
      'Your focus determines your reality.',
      'The successful warrior is the average person with laser-like focus.',
      'Concentrate all your thoughts on the task at hand.',
    ];

    // Pick a random quote based on the current time
    final quoteIndex = DateTime.now().minute % quotes.length;

    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(
              Icons.format_quote,
              color: Theme.of(context).primaryColor,
              size: 28,
            ),
            const SizedBox(height: 8),
            Text(
              quotes[quoteIndex],
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                fontStyle: FontStyle.italic,
                color: Theme.of(context).textTheme.bodyMedium?.color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}