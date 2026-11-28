import 'package:flutter/material.dart';

/// Affiche le nombre d'éléments cochés et une barre de progression.
class ProgressHeader extends StatelessWidget {
  final int coches;
  final int total;

  const ProgressHeader({super.key, required this.coches, required this.total});

  @override
  Widget build(BuildContext context) {
    final progression = total == 0 ? 0.0 : coches / total;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$coches / $total éléments prêts',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(value: progression, minHeight: 10),
          ),
        ],
      ),
    );
  }
}