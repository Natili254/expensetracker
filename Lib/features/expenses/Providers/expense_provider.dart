import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/Models/expense.dart';
import '../data/Repository/expense_repository.dart';

final repositoryProvider = Provider((ref) => ExpenseRepository());

final expensesProvider = FutureProvider((ref) async {
  final repo = ref.watch(repositoryProvider);
  return repo.getAllExpenses();
});

final totalSpentProvider = FutureProvider((ref) async {
  final repo = ref.watch(repositoryProvider);
  return repo.getTotalSpent();
});

final expensesByCategoryProvider = FutureProvider.family<double, String>((ref, category) async {
  final repo = ref.watch(repositoryProvider);
  return repo.getTotalByCategory(category);
});

final monthlyExpensesProvider = FutureProvider.family<List<Expense>, (int, int)>((ref, params) async {
  final repo = ref.watch(repositoryProvider);
  return repo.getMonthlyExpenses(params.$1, params.$2);
});

final addExpenseProvider = FutureProvider.family((ref, Expense expense) async {
  final repo = ref.watch(repositoryProvider);
  await repo.addExpense(expense);
  ref.invalidate(expensesProvider);
  ref.invalidate(totalSpentProvider);
});

final deleteExpenseProvider = FutureProvider.family((ref, String id) async {
  final repo = ref.watch(repositoryProvider);
  await repo.deleteExpense(id);
  ref.invalidate(expensesProvider);
  ref.invalidate(totalSpentProvider);
});
