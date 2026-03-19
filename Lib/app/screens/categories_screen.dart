import 'package:flutter/material.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const categories = [
      ('Food', false, Icons.restaurant),
      ('Transport', false, Icons.directions_bus),
      ('Rent', false, Icons.home_outlined),
      ('Utilities', false, Icons.electric_bolt_outlined),
      ('Entertainment', false, Icons.movie_filter_outlined),
      ('Salary', true, Icons.account_balance_wallet_outlined),
      ('Shopping', false, Icons.shopping_bag_outlined),
      ('Health', false, Icons.favorite_border),
      ('Other', false, Icons.help_outline),
    ];

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Categories',
            style: TextStyle(fontSize: 42, fontWeight: FontWeight.w800),
          ),
          const Text(
            'Manage your spending categories',
            style: TextStyle(fontSize: 28, color: Color(0xFF64748B)),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: categories
                .map(
                  (c) => SizedBox(
                    width: 320,
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: const Color(0xFFEFF3FA),
                              child: Icon(c.$3, color: const Color(0xFF2563EB)),
                            ),
                            const SizedBox(width: 14),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  c.$1,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: c.$2
                                        ? const Color(0xFFDCFCE7)
                                        : const Color(0xFFFEE2E2),
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Text(
                                    c.$2 ? 'Income' : 'Expense',
                                    style: TextStyle(
                                      color: c.$2
                                          ? const Color(0xFF16A34A)
                                          : const Color(0xFFDC2626),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
