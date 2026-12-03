import 'package:flutter/material.dart';

class PropertyCategories extends StatefulWidget {
  const PropertyCategories({super.key});

  @override
  State<PropertyCategories> createState() => _PropertyCategoriesState();
}

class _PropertyCategoriesState extends State<PropertyCategories> {
  int selectedCategory = 0;

  final List<String> categories = [
    'All',
    'House',
    'Villa',
    'Apartment',
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        categories.length,
        (index) {
          final isSelected = selectedCategory == index;

          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    selectedCategory = index;
                  });
                },
                child: Container(
                  height: 42,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFFD9A65D)
                        : Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: const Color(0xFFEAE4DC),
                    ),
                  ),
                  child: Text(
                    categories[index],
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: isSelected
                          ? Colors.white
                          : const Color(0xFF10223E),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
