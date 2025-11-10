import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_quote_builder/controller/quote_controller.dart';
import 'package:product_quote_builder/screens/product_quote_preview.dart';
import 'package:product_quote_builder/screens/save_quote.dart';
import 'package:product_quote_builder/widgets/uihelper.dart';

class ProductQuoteForm extends StatelessWidget {
  ProductQuoteForm({super.key});

  final QuoteController controller = Get.find<QuoteController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: Text('Product Quote Builder'),
        backgroundColor: Colors.indigo.shade300,
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 20, right: 20, left: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Hi 👋,", style: TextStyle(fontSize: 30)),
                  TextButton(
                    onPressed: () => Get.to(SavedQuotes()),
                    child: Text(
                      'View saved Quote',
                      style: TextStyle(color: Colors.indigo),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Text(
                "Let's help you build your custom quote in seconds!",
                style: TextStyle(fontSize: 18),
              ),
              SizedBox(height: 30),
              Text('Client Information', style: TextStyle(fontSize: 20)),
              SizedBox(height: 15),
              Card(
                elevation: 2,
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    children: [
                      customtextfield(
                        hintText: "client Name",
                        lableText: "Name",
                        onChanged: (val) => controller.clientName.value = val,
                      ),
                      SizedBox(height: 15),
                      customtextfield(
                        hintText: "client Address",
                        lableText: "Address",
                        onChanged: (val) =>
                            controller.clientAddress.value = val,
                      ),
                      SizedBox(height: 15),
                      customtextfield(
                        hintText: "Reference No.",
                        lableText: "Reference No.",
                        onChanged: (val) => controller.referenceNo.value = val,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 30),
              Text('Product Details', style: TextStyle(fontSize: 20)),
              SizedBox(height: 15),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Tax Mode",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  Obx(
                    () => Row(
                      children: [
                        Text(
                          controller.isTaxInclusive.value
                              ? "Inclusive"
                              : "Exclusive",
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                        Transform.scale(
                          scale: 0.5,
                          child: Switch(
                            value: controller.isTaxInclusive.value,
                            onChanged: (value) {
                              controller.isTaxInclusive.value = value;
                            },
                            activeColor: Colors.green,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              Obx(
                () => Column(
                  children: List.generate(controller.items.length, (index) {
                    final item = controller.items[index];
                    return Card(
                      key: ValueKey(item.id),
                      elevation: 2,
                      color: Colors.white,
                      child: Padding(
                        padding: const EdgeInsets.all(15),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Item ${index + 1}'),
                                IconButton(
                                  onPressed: () =>
                                      controller.removeItemAt(index),

                                  icon: Icon(
                                    Icons.delete_outline,
                                    color: Colors.red,
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 15),
                            customtextfield(
                              lableText: 'Product/Services',
                              hintText: 'enter product name',
                              onChanged: (value) {
                                item.name = value;
                                controller.items.refresh();
                              },
                            ),
                            SizedBox(height: 15),
                            Row(
                              children: [
                                Expanded(
                                  child: customtextfield(
                                    lableText: 'Quantity',
                                    hintText: 'enter quantity',
                                    onChanged: (value) {
                                      item.quantity = int.tryParse(value) ?? 1;
                                      controller.items.refresh();
                                    },
                                  ),
                                ),
                                SizedBox(width: 15),
                                Expanded(
                                  child: customtextfield(
                                    lableText: 'Rate',
                                    hintText: 'enter rate',
                                    onChanged: (value) {
                                      item.rate = double.tryParse(value) ?? 0.0;
                                      controller.items.refresh();
                                    },
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 15),
                            Row(
                              children: [
                                Expanded(
                                  child: customtextfield(
                                    lableText: 'Discount',
                                    hintText: 'enter discount',
                                    onChanged: (value) {
                                      item.discount =
                                          double.tryParse(value) ?? 0.0;
                                      controller.items.refresh();
                                    },
                                  ),
                                ),
                                SizedBox(width: 15),
                                Expanded(
                                  child: customtextfield(
                                    lableText: 'Tax %',
                                    hintText: 'enter tax',
                                    onChanged: (value) {
                                      item.tax = double.tryParse(value) ?? 0.0;
                                      controller.items.refresh();
                                    },
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 15),
                            Align(
                              alignment: Alignment.centerRight,
                              child: Text(
                                "Total: ₹${item.total.toStringAsFixed(2)}",
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.blue,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              ),

              const SizedBox(height: 25),
              Center(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 14,
                    ),
                  ),
                  onPressed: controller.addItem,
                  icon: const Icon(Icons.add, color: Colors.white),
                  label: const Text(
                    "Add Product",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
              SizedBox(height: 30),

              Card(
                child: Obx(
                  () => Padding(
                    padding: const EdgeInsets.all(15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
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
                            fontSize: 18,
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
                  vertical: 50,
                ),
                child: Center(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 14,
                      ),
                    ),
                    onPressed: () {
                      Get.to(() => ProductQuotePreview());
                    },
                    child: const Text(
                      "Generate Quote Preview",
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
