import 'package:flutter/material.dart';
import '../models/app_models.dart';

class TopActionBar extends StatelessWidget {
  const TopActionBar({
    super.key,
    required this.section,
    required this.onAdd,
  });

  final AppSection section;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final label = section == AppSection.categories
        ? 'Add Category'
        : section == AppSection.transactions
            ? 'Add Transaction'
            : '+';

    return Row(
      children: [
        const Spacer(),
        FilledButton.icon(
          onPressed: onAdd,
          icon: const Icon(Icons.add),
          label: Text(label),
          style: FilledButton.styleFrom(
            backgroundColor: const Color(0xFF2563EB),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),
      ],
    );
  }
}
