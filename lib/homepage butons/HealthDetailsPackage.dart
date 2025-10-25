import 'package:flutter/material.dart';

class HealthPackageDetailPage extends StatelessWidget {
  final String title;
  final String imagePath;
  final List<String> features;

  const HealthPackageDetailPage({
    Key? key,
    required this.title,
    required this.imagePath,
    required this.features,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final String description = _getDescriptionForPackage(title);
    final String price = _getPriceForPackage(title);
    final List<Map<String, String>> suggestedProducts = _getSuggestedProducts(
      title,
    );

    return Scaffold(
      appBar: AppBar(title: Text(title), backgroundColor: Colors.blue.shade600),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                imagePath,
                width: double.infinity,
                height: 220,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),

            // Title
            Text(
              title,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            // Price
            Text(
              'Starting from ₹$price',
              style: TextStyle(
                fontSize: 18,
                color: Colors.green.shade700,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Divider(height: 30),

            // Overview
            const Text(
              'Package Overview',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: const TextStyle(fontSize: 16, height: 1.4),
            ),

            const SizedBox(height: 20),

            // Features
            const Text(
              'What’s Included',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ...features.map(
              (feature) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    const Icon(
                      Icons.check_circle_outline,
                      color: Colors.teal,
                      size: 22,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        feature,
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Book Now Button
            Center(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade700,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 14,
                  ),
                  textStyle: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Booking functionality coming soon!'),
                      backgroundColor: Colors.blue,
                    ),
                  );
                },
                icon: const Icon(Icons.calendar_today),
                label: const Text("Book Appointment"),
              ),
            ),

            const SizedBox(height: 30),

            // Suggested Products
            if (suggestedProducts.isNotEmpty) ...[
              const Text(
                'Suggested Products',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: suggestedProducts.length,
                itemBuilder: (context, index) {
                  final product = suggestedProducts[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          product['imageUrl']!,
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        ),
                      ),
                      title: Text(
                        product['name']!,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Text("Price: ₹${product['price']}"),
                      trailing: const Icon(Icons.shopping_cart),
                    ),
                  );
                },
              ),
            ],

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // Sample Description
  String _getDescriptionForPackage(String title) {
    switch (title.toLowerCase()) {
      case "children's healthcare":
        return "A full health care check-up for kids, including immunizations, nutrition assessments, and pediatrician consults.";
      case "women's healthcare":
        return "Health services for women including gynecological checkups, hormonal testing, and well-woman care.";
      case "men's healthcare":
        return "Includes cardiovascular screening, fitness planning, and prostate evaluation for men’s wellness.";
      default:
        return "A customized healthcare package offering a range of preventive and wellness services.";
    }
  }

  // Sample Price
  String _getPriceForPackage(String title) {
    switch (title.toLowerCase()) {
      case "children's healthcare":
        return "899";
      case "women's healthcare":
        return "1299";
      case "men's healthcare":
        return "1099";
      default:
        return "999";
    }
  }

  // Suggested Products
  List<Map<String, String>> _getSuggestedProducts(String title) {
    switch (title.toLowerCase()) {
      case "children's healthcare":
        return [
          {
            'name': 'Kids Multivitamin Syrup',
            'imageUrl': 'assets/images/kids_syrup.jpg',
            'price': '150',
          },
          {
            'name': 'Children’s Cough Drops',
            'imageUrl': 'assets/images/kids_cough.jpg',
            'price': '80',
          },
          {
            'name': 'Immunity Booster Gummies',
            'imageUrl': 'assets/images/kids_gummies.jpg',
            'price': '220',
          },
        ];

      case "men's healthcare":
        return [
          {
            'name': 'Men’s Daily Multivitamin',
            'imageUrl': 'assets/images/mens1.jpg',
            'price': '300',
          },
          {
            'name': 'Prostate Support Capsules',
            'imageUrl': 'assets/images/mens2.jpg',
            'price': '250',
          },
          {
            'name': 'Energy Booster Tablets',
            'imageUrl': 'assets/images/mens3.jpg',
            'price': '275',
          },
        ];

      case "women's healthcare":
        return [
          {
            'name': 'Women’s Daily Multivitamin',
            'imageUrl': 'assets/images/tc.jpg',
            'price': '280',
          },
          {
            'name': 'Iron + Folic Acid Tablets',
            'imageUrl': 'assets/images/TZD.jpg',
            'price': '190',
          },
          {
            'name': 'Hair & Skin Gummies',
            'imageUrl': 'assets/images/sun.jpg',
            'price': '320',
          },
        ];

      default:
        return [];
    }
  }
}
