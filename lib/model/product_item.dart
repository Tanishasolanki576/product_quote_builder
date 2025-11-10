import 'package:flutter/material.dart';
import 'package:product_quote_builder/controller/quote_controller.dart';

class ProductItem {
  String id = UniqueKey().toString();
  String name;
  int quantity;
  double rate;
  double discount;
  double tax;

  ProductItem({
    this.name = '',
    this.quantity = 1,
    this.rate = 0.0,
    this.discount = 0.0,
    this.tax = 0.0,
  });

  double get total {
    double base = (rate - discount) * quantity;
    if (QuoteController.to.isTaxInclusive.value) {
      return base;
    } else {
      double taxAmount = base * (tax / 100);
      return base + taxAmount;
    }
    /* double discountRate = rate - discount;
    double subtotal = discountRate * quantity;
    double taxAmount = subtotal * (tax / 100);
    return subtotal + taxAmount;*/
  }

  Map<String, dynamic> toJson() => {
    'name': name,
    'quantity': quantity,
    'rate': rate,
    'discount': discount,
    'tax': tax,
  };

  // 🔹 Convert from JSON
  factory ProductItem.fromJson(Map<String, dynamic> json) => ProductItem(
    name: json['name'] ?? '',
    quantity: json['quantity'] ?? 1,
    rate: (json['rate'] ?? 0.0).toDouble(),
    discount: (json['discount'] ?? 0.0).toDouble(),
    tax: (json['tax'] ?? 0.0).toDouble(),
  );
}
