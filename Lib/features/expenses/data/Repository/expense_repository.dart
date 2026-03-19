import '../Models/expense.dart';
import '../../../../services/supabase_service.dart';

class ExpenseRepository {
  Future<void> init() async {
    // Supabase is initialized in main.dart via SupabaseService.initialize().
  }

  Future<void> addExpense(Expense expense) async {
    final response = await SupabaseService.client.functions.invoke(
      'add-expense',
      body: expense.toJson(),
    );

    if (response.error != null) {
      throw response.error!;
    }
  }

  Future<void> updateExpense(Expense expense) async {
    await SupabaseService.client
        .from('expenses')
        .update({
          'amount': expense.amount,
          'category': expense.category,
          'date': expense.date.toIso8601String(),
          'description': expense.description,
          'payment_method': expense.paymentMethod,
        })
        .eq('id', expense.id);
  }

  Future<void> deleteExpense(String id) async {
    await SupabaseService.client.from('expenses').delete().eq('id', id);
  }

  Future<List<Expense>> getAllExpenses() async {
    final response =
        await SupabaseService.client.functions.invoke('get-expenses');

    if (response.error != null) {
      throw response.error!;
    }

    final data = response.data;
    if (data == null || data is! Map<String, dynamic>) {
      return [];
    }

    final rows = data['data'];
    if (rows is! List) {
      return [];
    }

    return rows
        .whereType<Map<String, dynamic>>()
        .map(Expense.fromJson)
        .toList();
  }

  Future<List<Expense>> getExpensesByDate(DateTime date) async {
    final expenses = await getAllExpenses();
    return expenses
        .where((expense) =>
            expense.date.year == date.year &&
            expense.date.month == date.month &&
            expense.date.day == date.day)
        .toList();
  }

  Future<List<Expense>> getExpensesByCategory(String category) async {
    final expenses = await getAllExpenses();
    return expenses.where((expense) => expense.category == category).toList();
  }

  Future<double> getTotalSpent() async {
    final expenses = await getAllExpenses();
    return expenses.fold<double>(0.0, (sum, expense) => sum + expense.amount);
  }

  Future<double> getTotalByCategory(String category) async {
    final expenses = await getExpensesByCategory(category);
    return expenses.fold<double>(0.0, (sum, expense) => sum + expense.amount);
  }

  Future<List<Expense>> getMonthlyExpenses(int month, int year) async {
    final expenses = await getAllExpenses();
    return expenses
        .where((expense) =>
            expense.date.year == year && expense.date.month == month)
        .toList();
  }
}
