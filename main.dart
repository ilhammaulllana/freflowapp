import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';

import 'providers/app_state.dart';
import 'screens/login_screen.dart';
import 'screens/create_account_screen.dart';
import 'screens/premium_upgrade_screen.dart';
import 'screens/main_screen.dart';
import 'core/theme/app_colors.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppState()),
      ],
      child: const FreeFlowApp(),
    ),
  );
}

class FreeFlowApp extends StatelessWidget {
  const FreeFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(
      builder: (context, appState, child) {
        return MaterialApp(
          title: 'FreeFlow Freelance Suite',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            useMaterial3: true,
            scaffoldBackgroundColor: AppColors.background,
            colorScheme: ColorScheme.fromSeed(
              seedColor: AppColors.primary,
              brightness: appState.isDarkMode ? Brightness.dark : Brightness.light,
            ),
            textTheme: GoogleFonts.plusJakartaSansTextTheme(
              Theme.of(context).textTheme,
            ),
          ),
          home: appState.isLoggedIn ? const MainScreen() : const LoginScreen(),
          routes: {
            '/create_account': (context) => const CreateAccountScreen(),
            '/premium_upgrade': (context) => const PremiumUpgradeScreen(),
          },
        );
      },
    );
  }
}
