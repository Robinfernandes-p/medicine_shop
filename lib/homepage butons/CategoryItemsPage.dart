// homepage butons/CategoryItemsPage.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:presai/homepage%20butons/AppHeader.dart';
import 'package:presai/homepage%20butons/CartController.dart';
import 'medicine_dialog.dart'; // Import to use showMedicineDialog

class CategoryItemsPage extends StatelessWidget {
  final String category;
  final List<Map<String, String>> items;
  final String phoneNumber;

  CategoryItemsPage({
    Key? key,
    required this.category,
    required this.items,
    required this.phoneNumber,
  }) : super(key: key);

  final CartController cartController = Get.find<CartController>();
  final TextEditingController searchController = TextEditingController(); // Add searchController

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppHeader(
              phoneNumber: phoneNumber,
              searchController: searchController, // Pass searchController
              cartController: cartController, // Pass cartController
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: items.length,
                itemBuilder: (context, i) {
                  final item = items[i];
                  return Card(
                    elevation: 4,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      leading: Image.asset(
                        item['imageUrl']!,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                      title: Text(
                        item['name']!,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      trailing: ElevatedButton(
                        onPressed: () {
                          showMedicineDialog(context, item, cartController, category); // Use showMedicineDialog
                        },
                        child: const Text("Add"),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}