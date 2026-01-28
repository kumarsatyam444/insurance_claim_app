import 'package:uuid/uuid.dart';
import 'bill.dart';

enum ClaimStatus {
  draft,
  submitted,
  approved,
  rejected,
  partiallySettled,
}

extension ClaimStatusExtension on ClaimStatus {
  String get displayName {
    switch (this) {
      case ClaimStatus.draft:
        return 'Draft';
      case ClaimStatus.submitted:
        return 'Submitted';
      case ClaimStatus.approved:
        return 'Approved';
      case ClaimStatus.rejected:
        return 'Rejected';
      case ClaimStatus.partiallySettled:
        return 'Partially Settled';
    }
  }

  String get shortName {
    switch (this) {
      case ClaimStatus.draft:
        return 'Draft';
      case ClaimStatus.submitted:
        return 'Submitted';
      case ClaimStatus.approved:
        return 'Approved';
      case ClaimStatus.rejected:
        return 'Rejected';
      case ClaimStatus.partiallySettled:
        return 'Settled';
    }
  }
}

class Claim {
  final String claimId;
  final String patientName;
  final ClaimStatus claimStatus;
  final List<Bill> bills;
  final double advances;
  final double settlements;
  final DateTime createdAt;
  final DateTime updatedAt;

  Claim({
    String? claimId,
    required this.patientName,
    this.claimStatus = ClaimStatus.draft,
    List<Bill>? bills,
    this.advances = 0,
    this.settlements = 0,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : claimId = claimId ?? const Uuid().v4(),
        bills = bills ?? [],
        createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  double get totalBillAmount {
    return bills.fold(0, (sum, bill) => sum + bill.amount);
  }

  double get pendingAmount {
    return totalBillAmount - advances - settlements;
  }

  Claim copyWith({
    String? claimId,
    String? patientName,
    ClaimStatus? claimStatus,
    List<Bill>? bills,
    double? advances,
    double? settlements,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Claim(
      claimId: claimId ?? this.claimId,
      patientName: patientName ?? this.patientName,
      claimStatus: claimStatus ?? this.claimStatus,
      bills: bills ?? this.bills,
      advances: advances ?? this.advances,
      settlements: settlements ?? this.settlements,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'claimId': claimId,
      'patientName': patientName,
      'claimStatus': claimStatus.name,
      'bills': bills.map((b) => b.toJson()).toList(),
      'advances': advances,
      'settlements': settlements,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory Claim.fromJson(Map<String, dynamic> json) {
    return Claim(
      claimId: json['claimId'],
      patientName: json['patientName'],
      claimStatus: ClaimStatus.values.firstWhere(
        (e) => e.name == json['claimStatus'],
        orElse: () => ClaimStatus.draft,
      ),
      bills: (json['bills'] as List?)
              ?.map((b) => Bill.fromJson(b as Map<String, dynamic>))
              .toList() ??
          [],
      advances: (json['advances'] as num).toDouble(),
      settlements: (json['settlements'] as num).toDouble(),
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }
}
