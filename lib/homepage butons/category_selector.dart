import 'package:flutter/material.dart';
import '../data/category_data.dart';

class CategorySelector extends StatelessWidget {
  final String? selectedCategory;
  final ValueChanged<String> onCategorySelected;

  const CategorySelector({
    required this.selectedCategory,
    required this.onCategorySelected,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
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
                            : const Color(0xFFEDEDED),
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
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.12),
                      blurRadius: 8,
                      offset: const Offset(2, 4),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            );
          }).toList(),
    );
  }
}
