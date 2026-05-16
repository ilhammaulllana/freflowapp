import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../widgets/stat_card.dart';
import '../widgets/project_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FreeFlow', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary)),
        actions: [
          IconButton(icon: const Icon(Icons.timer_outlined), onPressed: () {}),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: FilledButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add),
              label: const Text('New Project'),
              style: FilledButton.styleFrom(backgroundColor: AppColors.primary),
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildIncomeGoalCard(),
            const SizedBox(height: 16),
            const Row(
              children: [
                Expanded(child: StatCard(title: 'Billable Hours', value: '124h', icon: Icons.trending_up, color: Colors.blue)),
                SizedBox(width: 16),
                Expanded(child: StatCard(title: 'Pending', value: '8', icon: Icons.pending_actions, color: Colors.orange)),
              ],
            ),
            const SizedBox(height: 24),
            _buildSectionHeader('Active Projects', 'View All'),
            const SizedBox(height: 16),
            SizedBox(
              height: 160,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  ProjectCard(title: 'Fintech App Redesign', subtitle: 'Nexus Systems Inc.', progress: 0.65, color: Colors.teal),
                  ProjectCard(title: 'E-commerce Branding', subtitle: 'SoleSoul Footwear', progress: 0.90, color: Colors.indigo),
                  ProjectCard(title: 'Travel UI Kit', subtitle: 'Internal Project', progress: 0.15, color: Colors.amber),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        icon: const Icon(Icons.timer),
        label: const Text('Start Timer'),
        backgroundColor: AppColors.primaryContainer,
        foregroundColor: Colors.white,
      ),
    );
  }

  Widget _buildIncomeGoalCard() {
    return Center(
      child: Card(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: AppColors.border),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const Text('Monthly Income', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 150,
                  height: 150,
                  child: CircularProgressIndicator(
                    value: 0.75,
                    strokeWidth: 12,
                    backgroundColor: Colors.grey.shade200,
                    color: AppColors.primary,
                  ),
                ),
                const Column(
                  children: [
                    Text('75%', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                    Text('of Goal', style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text('Rp15.000.000', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.primary)),
            const Text('Target: Rp20.000.000', style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, String actionLabel) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        TextButton(onPressed: () {}, child: Text(actionLabel)),
      ],
    );
  }
}
