import 'package:supabase_flutter/supabase_flutter.dart';

class ExpenseService {
  final supabase = Supabase.instance.client;

  // Get all expenses
  Future<List<Map<String, dynamic>>> getExpenses() async {
    try {
      final response = await supabase.functions.invoke('get-expenses');
      final data = response.data;

      if (data is List) {
        return data.whereType<Map<String, dynamic>>().toList();
      }

      if (data is Map<String, dynamic> && data['data'] is List) {
        return (data['data'] as List)
            .whereType<Map<String, dynamic>>()
            .toList();
      }

      return [];
    } catch (error) {
      throw Exception('Failed to fetch expenses: $error');
    }
  }

  // Add expense
  Future<Map<String, dynamic>> addExpense({
    required double amount,
    required String category,
    String? description,
    String? paymentMethod,
    String? date,
  }) async {
    try {
      final response = await supabase.functions.invoke(
        'add-expense',
        body: {
          'amount': amount,
          'category': category,
          'description': description,
          'payment_method': paymentMethod,
          'date': date,
        },
      );
      final data = response.data;
      if (data is Map<String, dynamic>) {
        return data;
      }

      return {'data': data};
    } catch (error) {
      throw Exception('Failed to add expense: $error');
    }
  }

  // Delete expense
  Future<void> deleteExpense(String id) async {
    try {
      await supabase.from('expenses').delete().eq('id', id);
    } catch (error) {
      throw Exception('Failed to delete expense: $error');
    }
  }
}
