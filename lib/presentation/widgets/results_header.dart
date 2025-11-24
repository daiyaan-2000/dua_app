import 'package:flutter/material.dart';

class ResultsHeader extends StatelessWidget {
  final String activeCategory;
  final int count;
  final IconData icon;

  const ResultsHeader({
    super.key,
    required this.activeCategory,
    required this.count,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final String plural = count == 1 ? "" : "s";

    return Row(
      children: [
        Icon(icon, color: Theme.of(context).colorScheme.primary),
        const SizedBox(width: 8),
        Text(
          "$activeCategory ($count Result$plural)",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
      ],
    );
  }
}
