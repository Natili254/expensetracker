import 'package:flutter/material.dart';

import 'app/screens/app_shell.dart';
import 'services/supabase_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  Object? initializationError;

  try {
    await SupabaseService.initialize();
  } catch (error) {
    initializationError = error;
  }

  runApp(ExpenseTrackerApp(initializationError: initializationError));
}

class ExpenseTrackerApp extends StatelessWidget {
  const ExpenseTrackerApp({super.key, this.initializationError});

  final Object? initializationError;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Expense Tracker',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF3F5F9),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2563EB),
          brightness: Brightness.light,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: Color(0xFFE5E7EB)),
          ),
        ),
      ),
      home: initializationError == null
          ? const AppShell()
          : SupabaseConfigurationErrorScreen(error: initializationError!),
    );
  }
}

class SupabaseConfigurationErrorScreen extends StatelessWidget {
  const SupabaseConfigurationErrorScreen({super.key, required this.error});

  final Object error;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Supabase is not configured',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Start the app with your Supabase project values:',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 16),
                    const SelectableText(
                      'flutter run --dart-define=SUPABASE_URL=https://jagbmgdpkqyizmfumfdt.supabase.co '
                      '--dart-define=SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.'
                      'eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImphZ2JtZ2Rwa3F5aXptZnVtZmR0Iiwicm9sZSI6'
                      'ImFub24iLCJpYXQiOjE3NzM2Nzk2NjIsImV4cCI6MjA4OTI1NTY2Mn0.'
                      'IfgozK5FgrfFsAwgTZ7_-Y5C1c0yKMqgGTxsfxigH7E',
                    ),
                    const SizedBox(height: 16),
                    Text(
                      '$error',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: const Color(0xFFB91C1C),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
