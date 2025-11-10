import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_quote_builder/controller/quote_controller.dart';

class ProductQuotePreview extends StatelessWidget {
  ProductQuotePreview({super.key});

  final QuoteController controller = Get.find<QuoteController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Quote Preview"),
        backgroundColor: Colors.indigo.shade300,
        actions: [
          PopupMenuButton(
            itemBuilder: (context) => [
              PopupMenuItem(
                child: Column(
                  children: [
                    TextButton(
                      onPressed: () => controller.saveQuote(),
                      child: Text('Save'),
                    ),
                    TextButton(onPressed: () {}, child: Text('Share')),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Obx(
          () => SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Client info
                Text(
                  "Client Name: ${controller.clientName.value}",
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text("Address: ${controller.clientAddress.value}"),
                Text("Reference No: ${controller.referenceNo.value}"),

                const SizedBox(height: 20),
                const Text(
                  "Quotation Preview",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),

                // Table of products
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    headingRowColor: MaterialStateColor.resolveWith(
                      (states) => Colors.indigo.shade50,
                    ),
                    columnSpacing: 20,
                    headingTextStyle: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.indigo,
                    ),
                    dataRowColor: MaterialStateColor.resolveWith(
                      (State) => Colors.grey.shade50,
                    ),
                    border: TableBorder.all(color: Colors.grey.shade300),
                    columns: const [
                      DataColumn(label: Text("Product")),
                      DataColumn(label: Text("Qty")),
                      DataColumn(label: Text("Rate")),
                      DataColumn(label: Text("Discount")),
                      DataColumn(label: Text("Tax %")),
                      DataColumn(label: Text("Total")),
                    ],
                    rows: controller.items.map((item) {
                      return DataRow(
                        cells: [
                          DataCell(
                            Text(item.name.isEmpty ? "Unnamed" : item.name),
                          ),
                          DataCell(Text(item.quantity.toString())),
                          DataCell(Text("₹${item.rate.toStringAsFixed(2)}")),
                          DataCell(
                            Text("₹${item.discount.toStringAsFixed(2)}"),
                          ),
                          DataCell(Text("${item.tax.toStringAsFixed(2)}%")),
                          DataCell(Text("₹${item.total.toStringAsFixed(2)}")),
                        ],
                      );
                    }).toList(),
                  ),
                ),

                const SizedBox(height: 20),
                const Divider(thickness: 1),

                // Totals section
                Align(
                  alignment: Alignment.centerRight,
                  child: Card(
                    elevation: 2,
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            "Subtotal: ₹${controller.subtotal.toStringAsFixed(2)}",
                          ),
                          Text(
                            "Total Tax: ₹${controller.totalTax.toStringAsFixed(2)}",
                          ),
                          const SizedBox(height: 5),
                          Text(
                            "Grand Total: ₹${controller.grandTotal.toStringAsFixed(2)}",
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 80,
                  ),
                  child: Center(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        // Future: implement PDF logic
                        Get.snackbar(
                          "Coming Soon",
                          "PDF export feature will be added later!",
                          snackPosition: SnackPosition.BOTTOM,
                        );
                      },
                      icon: const Icon(
                        Icons.picture_as_pdf,
                        color: Colors.white,
                      ),
                      label: const Text(
                        "Download as PDF",
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigo,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 30,
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
