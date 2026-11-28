import 'package:flutter/material.dart';

import '../models/voyage.dart';

/// Carte résumant un voyage : destination, voyageur et progression.
class TripCard extends StatelessWidget {
  final Voyage voyage;
  final VoidCallback onTap;

  const TripCard({super.key, required this.voyage, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                voyage.destination.nom,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 4),
              Text(
                '${voyage.voyageur.nom} · ${voyage.voyageur.dureeSejour} jours',
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: voyage.progression,
                  minHeight: 8,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${voyage.nbCoches} / ${voyage.elements.length} éléments prêts',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}