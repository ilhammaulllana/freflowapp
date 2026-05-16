import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state.dart';
import 'dashboard_screen.dart';
import 'clients_screen.dart';
import 'time_tracker_screen.dart';
import 'invoice_generator_screen.dart';
import 'premium_upgrade_screen.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    
    final screens = [
      const DashboardScreen(),
      const ClientsScreen(),
      const TimeTrackerScreen(),
      const InvoiceGeneratorScreen(),
      const PremiumUpgradeScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: appState.currentIndex,
        children: screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: appState.currentIndex,
        onDestinationSelected: (index) {
          context.read<AppState>().setIndex(index);
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.work_outline), selectedIcon: Icon(Icons.work), label: 'Projects'),
          NavigationDestination(icon: Icon(Icons.group_outlined), selectedIcon: Icon(Icons.group), label: 'Clients'),
          NavigationDestination(icon: Icon(Icons.schedule_outlined), selectedIcon: Icon(Icons.schedule), label: 'Time'),
          NavigationDestination(icon: Icon(Icons.receipt_long_outlined), selectedIcon: Icon(Icons.receipt_long), label: 'Invoices'),
          NavigationDestination(icon: Icon(Icons.star_outline), selectedIcon: Icon(Icons.star), label: 'Premium'),
        ],
      ),
    );
  }
}
