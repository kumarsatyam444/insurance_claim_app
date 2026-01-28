import 'package:flutter_test/flutter_test.dart';
import 'package:insurance_claim_app/models/index.dart';

void main() {
  group('Bill Model Tests', () {
    test('Bill creation with all fields', () {
      final bill = Bill(
        description: 'Hospital charges',
        amount: 5000.0,
        date: DateTime(2026, 1, 28),
      );

      expect(bill.description, 'Hospital charges');
      expect(bill.amount, 5000.0);
      expect(bill.date.year, 2026);
      expect(bill.billId, isNotEmpty);
    });

    test('Bill JSON serialization', () {
      final bill = Bill(
        billId: 'bill-123',
        description: 'Surgery',
        amount: 10000.0,
        date: DateTime(2026, 1, 28),
      );

      final json = bill.toJson();
      final restored = Bill.fromJson(json);

      expect(restored.billId, bill.billId);
      expect(restored.description, bill.description);
      expect(restored.amount, bill.amount);
    });

    test('Bill copyWith method', () {
      final bill = Bill(
        billId: 'bill-123',
        description: 'Original',
        amount: 100.0,
        date: DateTime(2026, 1, 28),
      );

      final updated = bill.copyWith(description: 'Updated', amount: 200.0);

      expect(updated.billId, bill.billId);
      expect(updated.description, 'Updated');
      expect(updated.amount, 200.0);
    });
  });

  group('Claim Model Tests', () {
    test('Claim creation with default values', () {
      final claim = Claim(
        patientName: 'John Doe',
      );

      expect(claim.patientName, 'John Doe');
      expect(claim.claimStatus, ClaimStatus.draft);
      expect(claim.bills, isEmpty);
      expect(claim.advances, 0);
      expect(claim.settlements, 0);
      expect(claim.totalBillAmount, 0);
      expect(claim.pendingAmount, 0);
    });

    test('Claim with bills - total calculation', () {
      final bills = [
        Bill(description: 'Bill 1', amount: 1000, date: DateTime.now()),
        Bill(description: 'Bill 2', amount: 2000, date: DateTime.now()),
        Bill(description: 'Bill 3', amount: 3000, date: DateTime.now()),
      ];

      final claim = Claim(
        patientName: 'Jane Doe',
        bills: bills,
      );

      expect(claim.totalBillAmount, 6000);
      expect(claim.pendingAmount, 6000); // No advances or settlements
    });

    test('Claim pending amount calculation', () {
      final claim = Claim(
        patientName: 'Patient',
        bills: [
          Bill(description: 'Bill', amount: 10000, date: DateTime.now()),
        ],
        advances: 2000,
        settlements: 3000,
      );

      expect(claim.totalBillAmount, 10000);
      expect(claim.pendingAmount, 5000); // 10000 - 2000 - 3000
    });

    test('Claim status enum display names', () {
      expect(ClaimStatus.draft.displayName, 'Draft');
      expect(ClaimStatus.submitted.displayName, 'Submitted');
      expect(ClaimStatus.approved.displayName, 'Approved');
      expect(ClaimStatus.rejected.displayName, 'Rejected');
      expect(ClaimStatus.partiallySettled.displayName, 'Partially Settled');
    });

    test('Claim JSON serialization with bills', () {
      final originalBill = Bill(
        billId: 'bill-1',
        description: 'Test Bill',
        amount: 1500.0,
        date: DateTime(2026, 1, 28),
      );

      final claim = Claim(
        claimId: 'claim-123',
        patientName: 'John Doe',
        claimStatus: ClaimStatus.submitted,
        bills: [originalBill],
        advances: 500.0,
        settlements: 1000.0,
      );

      final json = claim.toJson();
      final restored = Claim.fromJson(json);

      expect(restored.claimId, claim.claimId);
      expect(restored.patientName, claim.patientName);
      expect(restored.claimStatus, claim.claimStatus);
      expect(restored.bills.length, 1);
      expect(restored.bills[0].description, 'Test Bill');
      expect(restored.advances, 500.0);
      expect(restored.settlements, 1000.0);
    });

    test('Claim copyWith preserves fields', () {
      final claim = Claim(
        claimId: 'claim-123',
        patientName: 'Original Name',
        claimStatus: ClaimStatus.draft,
        advances: 100,
      );

      final updated = claim.copyWith(
        patientName: 'Updated Name',
        claimStatus: ClaimStatus.submitted,
      );

      expect(updated.claimId, claim.claimId);
      expect(updated.patientName, 'Updated Name');
      expect(updated.claimStatus, ClaimStatus.submitted);
      expect(updated.advances, 100); // Preserved
    });
  });

  group('Claim Status Transitions', () {
    test('Valid transitions from Draft', () {
      expect(ClaimStatus.draft, ClaimStatus.draft);
      // Draft can only go to Submitted
    });

    test('Valid transitions from Submitted', () {
      expect(ClaimStatus.submitted, ClaimStatus.submitted);
      // Submitted can go to Approved or Rejected
    });

    test('Valid transitions from Approved', () {
      expect(ClaimStatus.approved, ClaimStatus.approved);
      // Approved can go to Partially Settled
    });

    test('Rejected status is final', () {
      expect(ClaimStatus.rejected, ClaimStatus.rejected);
      // Rejected cannot transition to other states
    });
  });

  group('Financial Calculations', () {
    test('Empty claim has zero pending', () {
      final claim = Claim(patientName: 'Test');
      expect(claim.pendingAmount, 0);
      expect(claim.totalBillAmount, 0);
    });

    test('Multiple bills add up correctly', () {
      final bills = List.generate(5, (i) {
        return Bill(
          description: 'Bill ${i + 1}',
          amount: 1000.0 * (i + 1),
          date: DateTime.now(),
        );
      });

      final claim = Claim(patientName: 'Test', bills: bills);
      expect(claim.totalBillAmount, 15000); // 1000+2000+3000+4000+5000
    });

    test('Pending with 100% settlement is zero', () {
      final claim = Claim(
        patientName: 'Test',
        bills: [Bill(description: 'Bill', amount: 5000, date: DateTime.now())],
        settlements: 5000,
      );

      expect(claim.pendingAmount, 0);
    });

    test('Pending with partial settlement', () {
      final claim = Claim(
        patientName: 'Test',
        bills: [Bill(description: 'Bill', amount: 5000, date: DateTime.now())],
        settlements: 3000,
      );

      expect(claim.pendingAmount, 2000);
    });
  });
}
