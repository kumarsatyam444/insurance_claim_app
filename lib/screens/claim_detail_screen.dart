import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/index.dart';
import '../providers/claim_provider.dart';
import '../utils/constants.dart';
import '../utils/formatters.dart';
import '../widgets/index.dart';
import 'bill_form_modal.dart';

class ClaimDetailScreen extends StatefulWidget {
  final Claim claim;

  const ClaimDetailScreen({Key? key, required this.claim}) : super(key: key);

  @override
  State<ClaimDetailScreen> createState() => _ClaimDetailScreenState();
}

class _ClaimDetailScreenState extends State<ClaimDetailScreen> {
  late ClaimProvider _claimProvider;
  late TextEditingController _advancesController;
  late TextEditingController _settlementsController;

  @override
  void initState() {
    super.initState();
    _claimProvider = context.read<ClaimProvider>();
    _advancesController = TextEditingController(
      text: widget.claim.advances.toString(),
    );
    _settlementsController = TextEditingController(
      text: widget.claim.settlements.toString(),
    );
  }

  @override
  void dispose() {
    _advancesController.dispose();
    _settlementsController.dispose();
    super.dispose();
  }

  void _updateAdvances() {
    final value = double.tryParse(_advancesController.text);
    if (value != null && value >= 0) {
      _claimProvider.updateClaimAdvances(widget.claim.claimId, value);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Advances updated'),
          backgroundColor: AppColors.success,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid amount'),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  void _updateSettlements() {
    final value = double.tryParse(_settlementsController.text);
    if (value != null && value >= 0) {
      _claimProvider.updateClaimSettlements(widget.claim.claimId, value);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Settlements updated'),
          backgroundColor: AppColors.success,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid amount'),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  void _changeStatus(ClaimStatus newStatus) {
    _claimProvider.updateClaimStatus(widget.claim.claimId, newStatus);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Status changed to ${newStatus.displayName}'),
        backgroundColor: AppColors.success,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.primary,
        title: const Text(
          'Claim Details',
          style: TextStyle(
            fontSize: AppFonts.headlineMedium,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Consumer<ClaimProvider>(
        builder: (context, claimProvider, _) {
          final updatedClaim = claimProvider.getClaimById(widget.claim.claimId);
          if (updatedClaim == null) {
            return const Center(child: Text('Claim not found'));
          }

          final availableStatuses =
              claimProvider.getAvailableNextStatuses(updatedClaim.claimStatus);

          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Patient Info Card
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Patient Information',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Name',
                                  style: TextStyle(
                                    fontSize: AppFonts.bodySmall,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                                const SizedBox(height: AppSpacing.xs),
                                Text(
                                  updatedClaim.patientName,
                                  style: const TextStyle(
                                    fontSize: AppFonts.bodyLarge,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  'Status',
                                  style: TextStyle(
                                    fontSize: AppFonts.bodySmall,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                                const SizedBox(height: AppSpacing.xs),
                                StatusBadge(status: updatedClaim.claimStatus),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Divider(color: AppColors.textSecondary.withValues(alpha: 0.2)),
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          'Claim ID',
                          style: TextStyle(
                            fontSize: AppFonts.bodySmall,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          updatedClaim.claimId,
                          style: const TextStyle(
                            fontSize: AppFonts.bodyLarge,
                            fontFamily: 'monospace',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),

                // Financial Summary
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Financial Summary',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        _buildFinancialRow(
                          'Total Bills',
                          Formatters.formatCurrency(updatedClaim.totalBillAmount),
                          AppColors.primary,
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        _buildFinancialRow(
                          'Advances',
                          Formatters.formatCurrency(updatedClaim.advances),
                          AppColors.warning,
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        _buildFinancialRow(
                          'Settlements',
                          Formatters.formatCurrency(updatedClaim.settlements),
                          AppColors.success,
                        ),
                        Divider(
                          color: AppColors.textSecondary.withValues(alpha: 0.2),
                          height: AppSpacing.lg,
                        ),
                        _buildFinancialRow(
                          'Pending Amount',
                          Formatters.formatCurrency(updatedClaim.pendingAmount),
                          updatedClaim.pendingAmount > 0
                              ? AppColors.error
                              : AppColors.success,
                          isBold: true,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),

                // Update Financial Fields
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Update Payments',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        TextFormField(
                          controller: _advancesController,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          decoration: InputDecoration(
                            labelText: 'Advances',
                            prefixText: '\$ ',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(AppRadius.lg),
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _updateAdvances,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.warning,
                            ),
                            child: const Text(
                              'Update Advances',
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        TextFormField(
                          controller: _settlementsController,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          decoration: InputDecoration(
                            labelText: 'Settlements',
                            prefixText: '\$ ',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(AppRadius.lg),
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _updateSettlements,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.success,
                            ),
                            child: const Text(
                              'Update Settlements',
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),

                // Bills Section
                Text(
                  'Bills (${updatedClaim.bills.length})',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: AppSpacing.md),
                if (updatedClaim.bills.isEmpty)
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: Text(
                        'No bills added yet',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  )
                else
                  ...updatedClaim.bills.map((bill) {
                    return BillCard(
                      bill: bill,
                      onEdit: () {
                        showDialog(
                          context: context,
                          builder: (_) => BillFormModal(
                            claimId: updatedClaim.claimId,
                            bill: bill,
                          ),
                        );
                      },
                      onDelete: () {
                        _claimProvider.removeBillFromClaim(
                          updatedClaim.claimId,
                          bill.billId,
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Bill removed'),
                            backgroundColor: AppColors.error,
                          ),
                        );
                      },
                    );
                  }),
                const SizedBox(height: AppSpacing.md),
                SizedBox(
                  width: double.infinity,
                  height: 45,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (_) => BillFormModal(
                          claimId: updatedClaim.claimId,
                        ),
                      );
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('Add Bill'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppRadius.lg),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),

                // Status Change
                if (availableStatuses.isNotEmpty)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Change Status',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      ...availableStatuses.map((statusName) {
                        final status = ClaimStatus.values.firstWhere(
                          (e) => e.displayName == statusName,
                        );
                        return Padding(
                          padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                          child: SizedBox(
                            width: double.infinity,
                            height: 45,
                            child: ElevatedButton(
                              onPressed: () => _changeStatus(status),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primary,
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(AppRadius.lg),
                                ),
                              ),
                              child: Text(
                                'Change to $statusName',
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                const SizedBox(height: AppSpacing.xl),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildFinancialRow(
    String label,
    String amount,
    Color color, {
    bool isBold = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: AppFonts.bodyLarge,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
            color: AppColors.textPrimary,
          ),
        ),
        Text(
          amount,
          style: TextStyle(
            fontSize: AppFonts.bodyLarge,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
            color: color,
          ),
        ),
      ],
    );
  }
}
