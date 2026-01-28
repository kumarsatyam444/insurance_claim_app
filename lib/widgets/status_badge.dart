import 'package:flutter/material.dart';
import '../models/index.dart';
import '../utils/constants.dart';

class StatusBadge extends StatelessWidget {
  final ClaimStatus status;
  final bool small;

  const StatusBadge({
    Key? key,
    required this.status,
    this.small = false,
  }) : super(key: key);

  Color getStatusColor() {
    switch (status) {
      case ClaimStatus.draft:
        return AppColors.draftColor;
      case ClaimStatus.submitted:
        return AppColors.submittedColor;
      case ClaimStatus.approved:
        return AppColors.approvedColor;
      case ClaimStatus.rejected:
        return AppColors.rejectedColor;
      case ClaimStatus.partiallySettled:
        return AppColors.partiallySettledColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = getStatusColor();
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: small ? 8 : 12,
        vertical: small ? 4 : 6,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.2),
        border: Border.all(color: color),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Text(
        status.displayName,
        style: TextStyle(
          color: color,
          fontSize: small ? 11 : 13,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
