import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import '../data/category_data.dart';
import 'package:presai/homepage butons/HealthDetailsPackage.dart';

// 🟢 Popular Medicines (Default View)
Widget buildPopularMedicines(BuildContext context) {
  final List<Map<String, String>> popularItems =
      categoryData.values.expand((list) => list).take(6).toList();

  return Padding(
    padding: const EdgeInsets.all(16),
    child: Column(
      children: [
        const Align(
          alignment: Alignment.centerLeft,
          child: Text(
            "Popular Medicines",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          ),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: GridView.builder(
            itemCount: popularItems.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.8,
            ),
            itemBuilder: (context, index) {
              final item = popularItems[index];
              return Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Image.asset(
                          item['imageUrl'] ?? "",
                          fit: BoxFit.contain,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        item['name'] ?? "",
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        "₹${item['price'] ?? '--'}",
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    ),
  );
}

// 🟢 Offers Section
Widget buildOffers() {
  final offers = [
    {"title": "Flat 20% OFF on first order", "color": Colors.pinkAccent},
    {"title": "Free delivery on orders above ₹500", "color": Colors.green},
    {"title": "Buy 2 Get 1 Free", "color": Colors.deepPurple},
  ];

  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Exclusive Offers",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 120,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: offers.length,
            itemBuilder: (context, index) {
              final offer = offers[index];
              return FadeInRight(
                child: Container(
                  width: 220,
                  margin: const EdgeInsets.only(right: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: offer['color'] as Color,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Center(
                    child: Text(
                      offer['title'] as String,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    ),
  );
}

// 🟢 Health Packages Section
Widget buildHealthPackages(BuildContext context) {
  final packages = [
    {
      "name": "children's healthcare",
      "price": "₹1999",
      "image": "assets/images/child_health.jpg",
    },
    {
      "name": "women's healthcare",
      "price": "₹999",
      "image": "assets/images/womens_health.jpg",
    },
    {
      "name": "men's healthcare",
      "price": "₹1499",
      "image": "assets/images/mens_health.jpg",
    },
  ];

  return Padding(
    padding: const EdgeInsets.all(16),
    child: SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Health Packages",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: packages.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final pkg = packages[index];
              return FadeInUp(
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 4,
                  child: ListTile(
                    leading: Image.asset(pkg['image']!, width: 50),
                    title: Text(
                      pkg['name']!,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    subtitle: Text(
                      pkg['price']!,
                      style: const TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) => HealthPackageDetailPage(
                                title: pkg['name']!,
                                imagePath: pkg['image']!,
                                features: [
                                  "Doctor Consultation",
                                  "Blood Test",
                                  "Full Body Analysis",
                                ],
                              ),
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          ),
        ],
      ),
    ),
  );
}
