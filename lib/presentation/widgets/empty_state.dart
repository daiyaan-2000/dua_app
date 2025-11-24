import 'package:flutter/material.dart';

class EmptyStateWidget extends StatelessWidget {
  final String searchTerm;
  final String activeCategory;

  const EmptyStateWidget({
    super.key,
    required this.searchTerm,
    required this.activeCategory,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Colors.grey.shade300,
            style: BorderStyle.solid,
          ),
        ),
        child: Column(
          children: [
            Text(
              'No duas found for "$searchTerm" in $activeCategory.',
              style: const TextStyle(fontSize: 16, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            const Text(
              'Try a broader term or select "All".',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
