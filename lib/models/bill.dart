import 'package:uuid/uuid.dart';

class Bill {
  final String billId;
  final String description;
  final double amount;
  final DateTime date;

  Bill({
    String? billId,
    required this.description,
    required this.amount,
    required this.date,
  }) : billId = billId ?? const Uuid().v4();

  Bill copyWith({
    String? billId,
    String? description,
    double? amount,
    DateTime? date,
  }) {
    return Bill(
      billId: billId ?? this.billId,
      description: description ?? this.description,
      amount: amount ?? this.amount,
      date: date ?? this.date,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'billId': billId,
      'description': description,
      'amount': amount,
      'date': date.toIso8601String(),
    };
  }

  factory Bill.fromJson(Map<String, dynamic> json) {
    return Bill(
      billId: json['billId'],
      description: json['description'],
      amount: json['amount'].toDouble(),
      date: DateTime.parse(json['date']),
    );
  }
}
