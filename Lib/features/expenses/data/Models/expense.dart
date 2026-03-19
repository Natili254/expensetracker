import 'package:hive/hive.dart';

part 'expense.g.dart';

@HiveType(typeId: 0)
class Expense extends HiveObject {
  @HiveField(0)
  late String id;

  @HiveField(1)
  late double amount;

  @HiveField(2)
  late String category;

  @HiveField(3)
  late DateTime date;

  @HiveField(4)
  late String? description;

  @HiveField(5)
  late String paymentMethod;

  Expense({
    required this.id,
    required this.amount,
    required this.category,
    required this.date,
    this.description,
    required this.paymentMethod,
  });

  factory Expense.fromJson(Map<String, dynamic> json) {
    final paymentMethod =
        (json['paymentMethod'] ?? json['payment_method'] ?? '') as String;
    final dateValue = json['date'];
    final parsedDate = dateValue is String
        ? DateTime.parse(dateValue)
        : DateTime.fromMillisecondsSinceEpoch(
            (dateValue as int?) ?? 0,
          );

    return Expense(
      id: (json['id'] ?? '').toString(),
      amount: (json['amount'] as num).toDouble(),
      category: (json['category'] ?? '').toString(),
      date: parsedDate,
      description: json['description']?.toString(),
      paymentMethod: paymentMethod,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'amount': amount,
      'category': category,
      'date': date.toIso8601String(),
      'description': description,
      'paymentMethod': paymentMethod,
    };
  }

  factory Expense.empty() {
    return Expense(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      amount: 0,
      category: 'Food',
      date: DateTime.now(),
      description: '',
      paymentMethod: 'Cash',
    );
  }
}
