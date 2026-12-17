import 'package:intl/intl.dart';
import 'cart_item.dart';

class Order {
  final String id;
  final DateTime date;
  final String customerName;
  final String customerEmail;
  final String customerPhone;
  final String customerAddress;
  final List<CartItem> items;

  Order({
    required this.id,
    required this.date,
    required this.customerName,
    this.customerEmail = '',
    this.customerPhone = '',
    this.customerAddress = '',
    required this.items,
  });

  double get total => items.fold(0.0, (sum, i) => sum + i.subtotal);
  int get itemCount => items.fold(0, (sum, i) => sum + i.quantity);

  String get formattedDate => DateFormat('dd MMM yyyy, HH:mm').format(date);

  String toReceiptText() {
    final b = StringBuffer()
      ..writeln('PRODUCT CATALOG STORE')
      ..writeln('Invoice : $id')
      ..writeln('Date    : $formattedDate')
      ..writeln('Customer: $customerName');
    if (customerEmail.isNotEmpty) b.writeln('Email   : $customerEmail');
    if (customerPhone.isNotEmpty) b.writeln('Phone   : $customerPhone');
    if (customerAddress.isNotEmpty) b.writeln('Address : $customerAddress');
    b.writeln('------------------------------');
    for (final i in items) {
      b
        ..writeln(i.product.title)
        ..writeln(
            '  ${i.quantity} x \$${i.product.price.toStringAsFixed(2)} = \$${i.subtotal.toStringAsFixed(2)}');
    }
    b
      ..writeln('------------------------------')
      ..writeln('TOTAL: \$${total.toStringAsFixed(2)}')
      ..writeln()
      ..writeln('Thank you for shopping, $customerName!');
    return b.toString();
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'date': date.toIso8601String(),
    'customerName': customerName,
    'customerEmail': customerEmail,
    'customerPhone': customerPhone,
    'customerAddress': customerAddress,
    'items': items.map((e) => e.toJson()).toList(),
  };

  factory Order.fromJson(Map<String, dynamic> json) => Order(
    id: json['id'] as String,
    date: DateTime.parse(json['date'] as String),
    customerName: json['customerName'] as String? ?? '',
    customerEmail: json['customerEmail'] as String? ?? '',
    customerPhone: json['customerPhone'] as String? ?? '',
    customerAddress: json['customerAddress'] as String? ?? '',
    items: (json['items'] as List)
        .map((e) => CartItem.fromJson(e as Map<String, dynamic>))
        .toList(),
  );
}
