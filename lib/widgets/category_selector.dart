import 'package:flutter/material.dart';
import 'package:presai/data/category_data.dart';
import 'package:presai/homepage%20butons/CustomHomePage.dart' show categoryData;

class CategorySelector extends StatelessWidget {
  final String? selectedCategory;
  final ValueChanged<String> onCategorySelected;

  const CategorySelector({
    Key? key,
    required this.selectedCategory,
    required this.onCategorySelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Shop by Category',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children:
              categoryData.keys.map((label) {
                final isSelected = selectedCategory == label;
                return GestureDetector(
                  onTap: () => onCategorySelected(label),
                  child: Container(
                    width: 120,
                    height: 60,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color:
                            isSelected
                                ? Colors.teal.shade700
                                : Colors.grey.shade200,
                        width: 2,
                      ),
                      image: DecorationImage(
                        image: AssetImage(
                          label == "Diabetes"
                              ? "assets/images/d1.jpg"
                              : label == "Cold & Flu"
                              ? "assets/images/cd3.jpg"
                              : label == "Heart & Blood Pressure"
                              ? "assets/images/cd1.jpg"
                              : label == "First Aid"
                              ? "assets/images/fst.jpeg"
                              : label == "Antibiotics"
                              ? "assets/images/anti.jpeg"
                              : "assets/images/sk1.jpeg",
                        ),
                        fit: BoxFit.cover,
                        colorFilter: ColorFilter.mode(
                          Colors.black.withOpacity(0.25),
                          BlendMode.darken,
                        ),
                      ),
                    ),
                    child: Center(
                      child: Text(
                        label,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          shadows: [
                            Shadow(
                              offset: Offset(1, 1),
                              blurRadius: 4,
                              color: Colors.black54,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
        ),
      ],
    );
  }
}
