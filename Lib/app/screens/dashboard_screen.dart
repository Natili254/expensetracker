import 'package:flutter/material.dart';
import '../models/app_models.dart';
import '../widgets/stat_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.balance,
    required this.income,
    required this.expense,
    required this.txns,
  });

  final double balance;
  final double income;
  final double expense;
  final List<Txn> txns;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Dashboard',
            style: TextStyle(fontSize: 42, fontWeight: FontWeight.w800),
          ),
          const Text(
            'Overview of your finances',
            style: TextStyle(fontSize: 28, color: Color(0xFF64748B)),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              StatCard(
                title: 'Current Balance',
                value: '\$${balance.toStringAsFixed(2)}',
                valueColor: Colors.black,
                icon: Icons.account_balance_wallet_outlined,
              ),
              StatCard(
                title: 'Income (Mo)',
                value: '\$${income.toStringAsFixed(2)}',
                valueColor: const Color(0xFF16A34A),
                icon: Icons.arrow_circle_up_outlined,
              ),
              StatCard(
                title: 'Expenses (Mo)',
                value: '\$${expense.toStringAsFixed(2)}',
                valueColor: const Color(0xFFDC2626),
                icon: Icons.arrow_circle_down_outlined,
              ),
              StatCard(
                title: 'Savings (Mo)',
                value: '\$${(income - expense).toStringAsFixed(2)}',
                valueColor: const Color(0xFF9333EA),
                icon: Icons.savings_outlined,
              ),
            ],
          ),
          const SizedBox(height: 20),
          LayoutBuilder(
            builder: (context, constraints) {
              final stacked = constraints.maxWidth < 1100;
              if (stacked) {
                return Column(
                  children: [
                    _bigPanel('This Month', 'No data yet'),
                    const SizedBox(height: 16),
                    _bigPanel(
                      'Recent Transactions',
                      txns.isEmpty
                          ? 'No transactions yet.'
                          : '${txns.length} transaction(s)',
                    ),
                  ],
                );
              }
              return Row(
                children: [
                  Expanded(child: _bigPanel('This Month', 'No data yet')),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _bigPanel(
                      'Recent Transactions',
                      txns.isEmpty
                          ? 'No transactions yet.'
                          : '${txns.length} transaction(s)',
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _bigPanel(String title, String body) {
    return Card(
      child: SizedBox(
        height: 360,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(fontSize: 34, fontWeight: FontWeight.w700),
              ),
              const Spacer(),
              Center(
                child: Text(
                  body,
                  style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 30),
                ),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
