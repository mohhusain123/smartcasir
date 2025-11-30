import 'cart_item.dart';

class Transaction {
  final int id;
  final double totalAmount;
  final double paidAmount;
  final double changeAmount;
  final DateTime transactionDate;
  final List<CartItem> items;

  Transaction({
    required this.id,
    required this.totalAmount,
    required this.paidAmount,
    required this.changeAmount,
    required this.transactionDate,
    required this.items,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'],
      totalAmount: json['total_amount'].toDouble(),
      paidAmount: json['paid_amount'].toDouble(),
      changeAmount: json['change_amount'].toDouble(),
      transactionDate: DateTime.parse(json['transaction_date']),
      items: (json['items'] as List)
          .map((item) => CartItem.fromJson(item))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'total_amount': totalAmount,
      'paid_amount': paidAmount,
      'change_amount': changeAmount,
      'transaction_date': transactionDate.toIso8601String(),
      'items': items.map((item) => item.toJson()).toList(),
    };
  }
}
