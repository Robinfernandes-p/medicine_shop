import 'package:flutter/material.dart';

class SurgeryPage extends StatelessWidget {
  const SurgeryPage({Key? key}) : super(key: key);

  final Map<String, List<Map<String, String>>> surgeryData = const {
    'Heart Surgery': [
      {'name': 'Bypass', 'price': '50000'},
    ],
    'Eye Surgery': [
      {'name': 'Cataract', 'price': '20000'},
    ],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Surgery Items')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children:
              surgeryData.entries.map((entry) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      entry.key,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Column(
                      children:
                          entry.value.map((item) {
                            return Card(
                              child: ListTile(
                                title: Text(item['name']!),
                                subtitle: Text("₹ ${item['price']}"),
                              ),
                            );
                          }).toList(),
                    ),
                    const SizedBox(height: 20),
                  ],
                );
              }).toList(),
        ),
      ),
    );
  }
}
