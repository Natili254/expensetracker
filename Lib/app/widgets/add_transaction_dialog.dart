import 'package:flutter/material.dart';
import '../models/app_models.dart';

class AddTransactionDialog extends StatefulWidget {
  const AddTransactionDialog({super.key, required this.onSubmit});

  final ValueChanged<Txn> onSubmit;

  @override
  State<AddTransactionDialog> createState() => _AddTransactionDialogState();
}

class _AddTransactionDialogState extends State<AddTransactionDialog> {
  final titleCtrl = TextEditingController();
  final amountCtrl = TextEditingController();
  String category = 'Food';
  bool isIncome = false;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Transaction'),
      content: SizedBox(
        width: 420,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleCtrl,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: amountCtrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(labelText: 'Amount'),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              value: category,
              items: const [
                'Food',
                'Transport',
                'Rent',
                'Utilities',
                'Entertainment',
                'Salary',
                'Shopping',
                'Health',
                'Other',
              ]
                  .map((e) => DropdownMenuItem<String>(value: e, child: Text(e)))
                  .toList(),
              onChanged: (v) => setState(() => category = v ?? 'Food'),
              decoration: const InputDecoration(labelText: 'Category'),
            ),
            const SizedBox(height: 8),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Mark as income'),
              value: isIncome,
              onChanged: (v) => setState(() => isIncome = v),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton.icon(
          onPressed: () {
            final amount = double.tryParse(amountCtrl.text.trim());
            if (titleCtrl.text.trim().isEmpty || amount == null) {
              return;
            }
            widget.onSubmit(
              Txn(
                title: titleCtrl.text.trim(),
                category: category,
                amount: amount,
                date: DateTime.now(),
                isIncome: isIncome,
              ),
            );
            Navigator.pop(context);
          },
          icon: const Icon(Icons.add),
          label: const Text('Add'),
        ),
      ],
    );
  }

  @override
  void dispose() {
    titleCtrl.dispose();
    amountCtrl.dispose();
    super.dispose();
  }
}
