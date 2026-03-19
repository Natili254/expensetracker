enum AppSection { dashboard, transactions, reports, categories, settings }

class Txn {
  Txn({
    required this.title,
    required this.category,
    required this.amount,
    required this.date,
    required this.isIncome,
  });

  final String title;
  final String category;
  final double amount;
  final DateTime date;
  final bool isIncome;
}
