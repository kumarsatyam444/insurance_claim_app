import 'package:flutter/material.dart';
import '../models/index.dart';
import '../utils/constants.dart';
import '../utils/formatters.dart';

class BillCard extends StatelessWidget {
  final Bill bill;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const BillCard({
    Key? key,
    required this.bill,
    this.onEdit,
    this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    bill.description,
                    style: const TextStyle(
                      fontSize: AppFonts.bodyLarge,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Date: ${Formatters.formatDate(bill.date)}',
                    style: const TextStyle(
                      fontSize: AppFonts.bodySmall,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  Formatters.formatCurrency(bill.amount),
                  style: const TextStyle(
                    fontSize: AppFonts.headlineSmall,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (onEdit != null)
                      IconButton(
                        iconSize: 18,
                        icon: const Icon(Icons.edit, color: AppColors.primary),
                        onPressed: onEdit,
                      ),
                    if (onDelete != null)
                      IconButton(
                        iconSize: 18,
                        icon:
                            const Icon(Icons.delete, color: AppColors.error),
                        onPressed: onDelete,
                      ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
