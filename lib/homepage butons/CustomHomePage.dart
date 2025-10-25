// homepage butons/CustomHomePage.dart
import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:presai/AnimatedNotification.dart';
import 'package:presai/homepage%20butons/AppHeader.dart';
import 'package:presai/homepage%20butons/CartController.dart';
import '../data/category_data.dart';
import 'category_selector.dart';
import 'medicine_grid.dart';
import 'home_sections.dart';

class CustomHomePage extends StatefulWidget {
  final String phoneNumber;
  const CustomHomePage({required this.phoneNumber, Key? key}) : super(key: key);

  @override
  State<CustomHomePage> createState() => _CustomHomePageState();
}

class _CustomHomePageState extends State<CustomHomePage> {
  String? selectedCategory;
  final CartController cartController = Get.find<CartController>();
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Sync searchController with CartController
    searchController.addListener(() {
      cartController.updateSearchQuery(searchController.text);
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Gradient Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF2193b0), Color(0xFF6dd5ed)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FadeInDown(
                      child: AppHeader(
                        phoneNumber: widget.phoneNumber,
                        searchController: searchController,
                        cartController: cartController,
                      ),
                    ),
                  ],
                ),
              ),

              // Category Title + Selector
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text(
                      'Shop by Category',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    Center(
                      child: CategorySelector(
                        selectedCategory: selectedCategory,
                        onCategorySelected: (category) {
                          setState(() => selectedCategory = category);
                          showAnimatedNotification(
                            context,
                            message: "$category selected",
                            icon: Icons.category,
                            color: Colors.blueAccent,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),

              // Medicines Grid / Search Results / Popular Medicines
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.6,
                child: Obx(() {
                  // If there's a search query, show search results
                  if (cartController.searchQuery.value.isNotEmpty) {
                    return MedicineGrid(
                      title: 'Search Results',
                      items: cartController.searchResults,
                      cartController: cartController,
                    );
                  }

                  // If no category selected, show popular medicines
                  if (selectedCategory == null) {
                    return buildPopularMedicines(context);
                  }

                  // Show category items
                  final items = categoryData[selectedCategory] ?? [];
                  return MedicineGrid(
                    title: '$selectedCategory Medicines',
                    items: items,
                    cartController: cartController,
                  );
                }),
              ),

              const SizedBox(height: 20),

              // Offers Section
              buildOffers(),

              const SizedBox(height: 20),

              // Health Packages Section
              buildHealthPackages(context),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}