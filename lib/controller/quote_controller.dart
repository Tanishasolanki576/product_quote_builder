import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:product_quote_builder/model/product_item.dart';

class QuoteController extends GetxController {
  static QuoteController get to => Get.find<QuoteController>();

  final box = GetStorage();
  var clientName = ''.obs;
  var clientAddress = ''.obs;
  var referenceNo = ''.obs;
  RxBool isTaxInclusive = false.obs;

  var items = <ProductItem>[ProductItem()].obs;

  double get subtotal => items.fold(
    0,
    (sum, item) => sum + (item.rate - item.discount) * item.quantity,
  );

  double get totalTax => items.fold(
    0,
    (sum, item) =>
        sum + (item.rate - item.discount) * item.quantity * item.tax / 100,
  );
  double get grandTotal =>
      isTaxInclusive.value ? subtotal : subtotal + totalTax;

  void addItem() => items.add(ProductItem());
  /*void removeItem(ProductItem item) {
    items.remove(item);
  }*/

  void removeItemAt(int index) {
    if (index >= 0 && index < items.length) {
      items.removeAt(index);
    }
  }

  void saveQuote() {
    final quotes = box.read<List>('quotes') ?? [];

    final quoteData = {
      'clientName': clientName.value,
      'clientAddress': clientAddress.value,
      'referenceNo': referenceNo.value,
      'isTaxInclusive': isTaxInclusive.value,
      'items': items.map((i) => i.toJson()).toList(),
      'subtotal': subtotal,
      'totalTax': totalTax,
      'grandTotal': grandTotal,
      'savedAt': DateTime.now().toString(),
    };

    quotes.add(quoteData);
    box.write('quotes', quotes);

    Get.snackbar(
      "Saved",
      "Quote saved successfully!",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF4CAF50),
      colorText: Colors.white,
    );
  }

  // 🔹 Load quote data from GetStorage
  void loadQuote() {
    final savedData = box.read('last_quote');
    if (savedData != null) {
      clientName.value = savedData['clientName'];
      clientAddress.value = savedData['clientAddress'];
      referenceNo.value = savedData['referenceNo'];
      isTaxInclusive.value = savedData['isTaxInclusive'];

      items.value = (savedData['items'] as List)
          .map((item) => ProductItem.fromJson(item))
          .toList();
    }
  }
}
