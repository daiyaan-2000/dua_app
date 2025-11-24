import 'package:flutter/material.dart';
import '../../core/constants/category_icons.dart';

class CategoryNavigation extends StatelessWidget {
  final List<String> categories;
  final String activeCategory;
  final Function(String) onSelected;

  const CategoryNavigation({
    super.key,
    required this.categories,
    required this.activeCategory,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: categories.map((cat) {
          final bool isSelected = activeCategory == cat;
          final IconData icon = categoryIcons[cat] ?? Icons.category_outlined;

          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              avatar: Icon(
                icon,
                size: 18,
                color: isSelected
                    ? Colors.white
                    : Theme.of(context).colorScheme.primary,
              ),
              label: Text(cat),
              selected: isSelected,
              selectedColor: Theme.of(context).colorScheme.primary,
              onSelected: (selected) {
                if (selected) {
                  onSelected(cat);
                }
              },
              labelStyle: TextStyle(
                color: isSelected
                    ? Colors.white
                    : Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(
                  color: isSelected
                      ? Theme.of(context).colorScheme.primary
                      : Colors.teal.shade300,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
