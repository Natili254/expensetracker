import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_constants.dart';
import '../data/models/expense.dart';
import '../providers/expense_provider.dart';
import '../providers/filter_provider.dart';
import '../widgets/expense_card.dart';
import '../widgets/summary_card.dart';
import 'add_expense_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expenses = ref.watch(expensesProvider);
    final dateFilter = ref.watch(dateFilterProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('💰 Expense Tracker'),
        elevation: 0,
        backgroundColor: Colors.blue.shade500,
      ),
      body: expenses.when(
        data: (expenseList) {
          // Filter expenses based on date filter
          List<Expense> filteredExpenses = expenseList;
          final now = DateTime.now();

          if (dateFilter == DateFilter.today) {
            filteredExpenses = expenseList
                .where((e) =>
                    e.date.day == now.day &&
                    e.date.month == now.month &&
                    e.date.year == now.year)
                .toList();
          } else if (dateFilter == DateFilter.week) {
            final weekAgo = now.subtract(const Duration(days: 7));
            filteredExpenses = expenseList
                .where((e) =>
                    e.date.isAfter(weekAgo.subtract(const Duration(days: 1))) &&
                    e.date.isBefore(now.add(const Duration(days: 1))))
                .toList();
          } else if (dateFilter == DateFilter.month) {
            filteredExpenses = expenseList
                .where((e) =>
                    e.date.year == now.year && e.date.month == now.month)
                .toList();
          }

          // Sort by date (newest first)
          filteredExpenses.sort((a, b) => b.date.compareTo(a.date));

          return Column(
            children: [
              // Summary Card
              const SummaryCard(),

              // Filter and Transactions Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Transactions',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    PopupMenuButton<DateFilter>(
                      onSelected: (filter) {
                        ref.read(dateFilterProvider.notifier).state = filter;
                      },
                      itemBuilder: (context) => [
                        const PopupMenuItem(
                          value: DateFilter.today,
                          child: Text('Today'),
                        ),
                        const PopupMenuItem(
                          value: DateFilter.week,
                          child: Text('This Week'),
                        ),
                        const PopupMenuItem(
                          value: DateFilter.month,
                          child: Text('This Month'),
                        ),
                        const PopupMenuItem(
                          value: DateFilter.all,
                          child: Text('All'),
                        ),
                      ],
                      child: const Chip(label: Text('Filter')),
                    ),
                  ],
                ),
              ),

              // Empty State or Expenses List
              if (filteredExpenses.isEmpty)
                Expanded(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          filteredExpenses.isEmpty && expenseList.isNotEmpty
                              ? '📭 No expenses for this period'
                              : '💸 No expenses yet',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Add your first expense to get started',
                          style: TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                )
              else
                Expanded(
                  child: ListView.builder(
                    itemCount: filteredExpenses.length,
                    itemBuilder: (context, index) {
                      final expense = filteredExpenses[index];
                      return ExpenseCard(
                        expense: expense,
                        onTap: () {
                          // Navigate to details (optional)
                        },
                        onDelete: () {
                          ref.read(deleteExpenseProvider(expense.id));
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('✅ Expense deleted'),
                              duration: Duration(seconds: 2),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
            ],
          );
        },
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: 16),
              Text('Error: $error'),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const AddExpenseScreen(),
            ),
          );
        },
        backgroundColor: Colors.blue.shade500,
        child: const Icon(Icons.add, size: 28),
      ),
    );
  }
}