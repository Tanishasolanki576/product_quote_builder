import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:get/get.dart';
import 'package:product_quote_builder/controller/quote_controller.dart';
import 'package:product_quote_builder/model/product_item.dart';
import 'package:product_quote_builder/screens/product_quote_preview.dart';

class SavedQuotes extends StatelessWidget {
  final box = GetStorage();

  SavedQuotes({super.key});

  @override
  Widget build(BuildContext context) {
    final quotes = box.read<List>('quotes') ?? [];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Saved Quotes"),
        backgroundColor: Colors.indigo.shade300,
      ),
      body: quotes.isEmpty
          ? const Center(child: Text("No saved quotes found"))
          : ListView.builder(
              itemCount: quotes.length,
              itemBuilder: (context, index) {
                final q = quotes[index];
                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    title: Text(q['clientName']),
                    subtitle: Text(
                      "Total: ₹${q['grandTotal'].toStringAsFixed(2)}\nSaved on: ${q['savedAt']}",
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                    onTap: () {
                      // 🔹 Load this quote into controller for preview
                      final controller = Get.find<QuoteController>();
                      controller.clientName.value = q['clientName'];
                      controller.clientAddress.value = q['clientAddress'];
                      controller.referenceNo.value = q['referenceNo'];
                      controller.isTaxInclusive.value = q['isTaxInclusive'];
                      controller.items.value = (q['items'] as List)
                          .map((i) => ProductItem.fromJson(i))
                          .toList();

                      Get.to(() => ProductQuotePreview());
                    },
                  ),
                );
              },
            ),
    );
  }
}
