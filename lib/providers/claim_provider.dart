import 'package:flutter/material.dart';
import '../models/index.dart';

class ClaimProvider extends ChangeNotifier {
  final List<Claim> _claims = [];

  List<Claim> get claims => _claims;

  Claim? getClaimById(String claimId) {
    try {
      return _claims.firstWhere((c) => c.claimId == claimId);
    } catch (e) {
      return null;
    }
  }

  void addClaim(Claim claim) {
    _claims.add(claim);
    notifyListeners();
  }

  void updateClaim(Claim claim) {
    final index = _claims.indexWhere((c) => c.claimId == claim.claimId);
    if (index != -1) {
      _claims[index] = claim;
      notifyListeners();
    }
  }

  void deleteClaim(String claimId) {
    _claims.removeWhere((c) => c.claimId == claimId);
    notifyListeners();
  }

  void addBillToClaim(String claimId, Bill bill) {
    final index = _claims.indexWhere((c) => c.claimId == claimId);
    if (index != -1) {
      final claim = _claims[index];
      final updatedBills = [...claim.bills, bill];
      _claims[index] = claim.copyWith(
        bills: updatedBills,
        updatedAt: DateTime.now(),
      );
      notifyListeners();
    }
  }

  void updateBillInClaim(String claimId, Bill bill) {
    final index = _claims.indexWhere((c) => c.claimId == claimId);
    if (index != -1) {
      final claim = _claims[index];
      final billIndex = claim.bills.indexWhere((b) => b.billId == bill.billId);
      if (billIndex != -1) {
        final updatedBills = List<Bill>.from(claim.bills);
        updatedBills[billIndex] = bill;
        _claims[index] = claim.copyWith(
          bills: updatedBills,
          updatedAt: DateTime.now(),
        );
        notifyListeners();
      }
    }
  }

  void removeBillFromClaim(String claimId, String billId) {
    final index = _claims.indexWhere((c) => c.claimId == claimId);
    if (index != -1) {
      final claim = _claims[index];
      final updatedBills =
          claim.bills.where((b) => b.billId != billId).toList();
      _claims[index] = claim.copyWith(
        bills: updatedBills,
        updatedAt: DateTime.now(),
      );
      notifyListeners();
    }
  }

  void updateClaimStatus(String claimId, ClaimStatus newStatus) {
    final claim = getClaimById(claimId);
    if (claim != null) {
      // Validate status transitions
      if (_isValidStatusTransition(claim.claimStatus, newStatus)) {
        updateClaim(claim.copyWith(
          claimStatus: newStatus,
          updatedAt: DateTime.now(),
        ));
      }
    }
  }

  void updateClaimAdvances(String claimId, double amount) {
    final claim = getClaimById(claimId);
    if (claim != null) {
      updateClaim(claim.copyWith(
        advances: amount,
        updatedAt: DateTime.now(),
      ));
    }
  }

  void updateClaimSettlements(String claimId, double amount) {
    final claim = getClaimById(claimId);
    if (claim != null) {
      if (amount < claim.totalBillAmount &&
          claim.claimStatus == ClaimStatus.approved) {
        updateClaim(claim.copyWith(
          settlements: amount,
          claimStatus: ClaimStatus.partiallySettled,
          updatedAt: DateTime.now(),
        ));
      } else {
        updateClaim(claim.copyWith(
          settlements: amount,
          updatedAt: DateTime.now(),
        ));
      }
    }
  }

  bool _isValidStatusTransition(ClaimStatus from, ClaimStatus to) {
    // Draft -> Submitted
    if (from == ClaimStatus.draft && to == ClaimStatus.submitted) {
      return true;
    }
    // Submitted -> Approved or Rejected
    if (from == ClaimStatus.submitted &&
        (to == ClaimStatus.approved || to == ClaimStatus.rejected)) {
      return true;
    }
    // Approved -> Partially Settled
    if (from == ClaimStatus.approved && to == ClaimStatus.partiallySettled) {
      return true;
    }
    // Partially Settled -> Approved (going back)
    if (from == ClaimStatus.partiallySettled && to == ClaimStatus.approved) {
      return true;
    }
    return false;
  }

  List<String> getAvailableNextStatuses(ClaimStatus currentStatus) {
    switch (currentStatus) {
      case ClaimStatus.draft:
        return ['Submitted'];
      case ClaimStatus.submitted:
        return ['Approved', 'Rejected'];
      case ClaimStatus.approved:
        return ['Partially Settled'];
      case ClaimStatus.partiallySettled:
        return ['Approved'];
      case ClaimStatus.rejected:
        return [];
    }
  }
}
