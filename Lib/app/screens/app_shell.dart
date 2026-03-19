import 'package:flutter/material.dart';
import '../models/app_models.dart';
import '../widgets/add_transaction_dialog.dart';
import '../widgets/navigation_sidebar.dart';
import '../widgets/top_action_bar.dart';
import 'categories_screen.dart';
import 'dashboard_screen.dart';
import 'reports_screen.dart';
import 'settings_screen.dart';
import 'transactions_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  AppSection section = AppSection.dashboard;
  bool sidebarExpanded = false;

  final List<Txn> txns = [];
  String query = '';
  String typeFilter = 'All Types';
  String dateFilter = 'All Dates';
  bool darkMode = false;
  bool notifications = true;

  double get income =>
      txns.where((t) => t.isIncome).fold<double>(0, (sum, t) => sum + t.amount);
  double get expense => txns
      .where((t) => !t.isIncome)
      .fold<double>(0, (sum, t) => sum + t.amount);
  double get balance => income - expense;

  List<Txn> get filteredTxns {
    return txns.where((t) {
      final typeOk =
          typeFilter == 'All Types' ||
          (typeFilter == 'Income' && t.isIncome) ||
          (typeFilter == 'Expense' && !t.isIncome);
      final queryOk =
          query.trim().isEmpty ||
          t.title.toLowerCase().contains(query.toLowerCase()) ||
          t.category.toLowerCase().contains(query.toLowerCase());
      final dateOk =
          dateFilter == 'All Dates' ||
          (dateFilter == 'This Month' &&
              t.date.month == DateTime.now().month &&
              t.date.year == DateTime.now().year);
      return typeOk && queryOk && dateOk;
    }).toList()..sort((a, b) => b.date.compareTo(a.date));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          NavigationSidebar(
            selected: section,
            expanded: sidebarExpanded,
            onToggleExpanded: () {
              setState(() => sidebarExpanded = !sidebarExpanded);
            },
            onSelect: (value) => setState(() => section = value),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
              child: Column(
                children: [
                  TopActionBar(section: section, onAdd: _showAddDialog),
                  const SizedBox(height: 20),
                  Expanded(child: _buildSection()),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection() {
    switch (section) {
      case AppSection.dashboard:
        return DashboardScreen(
          balance: balance,
          income: income,
          expense: expense,
          txns: txns,
        );
      case AppSection.transactions:
        return TransactionsScreen(
          items: filteredTxns,
          query: query,
          typeFilter: typeFilter,
          dateFilter: dateFilter,
          onQueryChanged: (value) => setState(() => query = value),
          onTypeChanged: (value) => setState(() => typeFilter = value),
          onDateChanged: (value) => setState(() => dateFilter = value),
        );
      case AppSection.reports:
        return ReportsScreen(
          income: income,
          expense: expense,
          txns: txns,
        );
      case AppSection.categories:
        return const CategoriesScreen();
      case AppSection.settings:
        return SettingsScreen(
          darkMode: darkMode,
          notifications: notifications,
          onDarkModeChanged: (value) => setState(() => darkMode = value),
          onNotificationsChanged: (value) =>
              setState(() => notifications = value),
        );
    }
  }

  Future<void> _showAddDialog() async {
    await showDialog<void>(
      context: context,
      builder: (context) => AddTransactionDialog(
        onSubmit: (txn) => setState(() => txns.add(txn)),
      ),
    );
  }
}
