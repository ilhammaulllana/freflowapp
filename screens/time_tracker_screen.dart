import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

class TimeTrackerScreen extends StatelessWidget {
  const TimeTrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Time Tracker')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              '02:45:12',
              style: TextStyle(fontSize: 64, fontWeight: FontWeight.bold, color: AppColors.primary),
            ),
            const SizedBox(height: 8),
            const Text('Fintech App Redesign', style: TextStyle(fontSize: 20, color: AppColors.textSecondary)),
            const SizedBox(height: 48),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  onPressed: () {},
                  backgroundColor: Colors.red.shade100,
                  foregroundColor: Colors.red,
                  elevation: 0,
                  child: const Icon(Icons.stop),
                ),
                const SizedBox(width: 24),
                FloatingActionButton.large(
                  onPressed: () {},
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  child: const Icon(Icons.pause, size: 36),
                ),
                const SizedBox(width: 24),
                FloatingActionButton(
                  onPressed: () {},
                  backgroundColor: Colors.grey.shade200,
                  foregroundColor: Colors.grey.shade700,
                  elevation: 0,
                  child: const Icon(Icons.flag),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
