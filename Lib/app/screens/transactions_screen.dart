import 'package:flutter/material.dart';
import '../models/app_models.dart';

class TransactionsScreen extends StatelessWidget {
  const TransactionsScreen({
    super.key,
    required this.items,
    required this.query,
    required this.typeFilter,
    required this.dateFilter,
    required this.onQueryChanged,
    required this.onTypeChanged,
    required this.onDateChanged,
  });

  final List<Txn> items;
  final String query;
  final String typeFilter;
  final String dateFilter;
  final ValueChanged<String> onQueryChanged;
  final ValueChanged<String> onTypeChanged;
  final ValueChanged<String> onDateChanged;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Transactions',
            style: TextStyle(fontSize: 42, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  TextField(
                    onChanged: onQueryChanged,
                    decoration: InputDecoration(
                      hintText: 'Search transactions...',
                      prefixIcon: const Icon(
                        Icons.search,
                        color: Color(0xFF94A3B8),
                      ),
                      filled: true,
                      fillColor: const Color(0xFFF8FAFC),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _dropdown(
                        value: typeFilter,
                        values: const ['All Types', 'Income', 'Expense'],
                        onChanged: (v) => onTypeChanged(v!),
                      ),
                      const SizedBox(width: 12),
                      _dropdown(
                        value: dateFilter,
                        values: const ['All Dates', 'This Month'],
                        onChanged: (v) => onDateChanged(v!),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 26),
          if (items.isEmpty)
            SizedBox(
              height: 360,
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    CircleAvatar(
                      radius: 38,
                      backgroundColor: Color(0xFFEFF3FA),
                      child: Icon(
                        Icons.search,
                        size: 38,
                        color: Color(0xFF94A3B8),
                      ),
                    ),
                    SizedBox(height: 14),
                    Text(
                      'No transactions found',
                      style: TextStyle(fontSize: 34, fontWeight: FontWeight.w700),
                    ),
                    Text(
                      'Try adjusting your filters or search query',
                      style: TextStyle(fontSize: 30, color: Color(0xFF64748B)),
                    ),
                  ],
                ),
              ),
            )
          else
            Column(
              children: items
                  .map(
                    (t) => Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: t.isIncome
                              ? const Color(0xFFDCFCE7)
                              : const Color(0xFFFEE2E2),
                          child: Icon(
                            t.isIncome ? Icons.trending_up : Icons.trending_down,
                            color: t.isIncome
                                ? const Color(0xFF16A34A)
                                : const Color(0xFFDC2626),
                          ),
                        ),
                        title: Text(t.title),
                        subtitle: Text(t.category),
                        trailing: Text(
                          '${t.isIncome ? '+' : '-'}\$${t.amount.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: t.isIncome
                                ? const Color(0xFF16A34A)
                                : const Color(0xFFDC2626),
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

  Widget _dropdown({
    required String value,
    required List<String> values,
    required void Function(String?) onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: DropdownButton<String>(
        value: value,
        underline: const SizedBox.shrink(),
        items: values
            .map((e) => DropdownMenuItem<String>(value: e, child: Text(e)))
            .toList(),
        onChanged: onChanged,
      ),
    );
  }
}
