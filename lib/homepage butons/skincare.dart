import 'package:flutter/material.dart';

class SkinCarePage extends StatelessWidget {
  final List<Map<String, String>> skinCareItems = [
    {'name': 'Face wash', 'imageUrl': 'assets/images/fwash.jpg'},
    {'name': 'Sunscreen', 'imageUrl': 'assets/images/sun.jpg'},
    {'name': 'Toner & Cleanser', 'imageUrl': 'assets/images/tc.jpeg'},
    {'name': 'Anti acne', 'imageUrl': 'assets/images/acne.jpg'},
    {'name': 'Pigmentation', 'imageUrl': 'assets/images/pment.jpeg'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Skin Care'),
        backgroundColor: Colors.pinkAccent,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: skinCareItems.length,
        itemBuilder: (context, i) {
          final item = skinCareItems[i];
          return Card(
            elevation: 4,
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(10),
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  item['imageUrl']!,
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(
                item['name']!,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                // You can navigate to product detail here if needed
              },
            ),
          );
        },
      ),
    );
  }
}
