import 'package:flutter/material.dart';

import '../models/voyage.dart';
import '../services/trips_repository.dart';
import '../widgets/trip_card.dart';
import 'checklist_screen.dart';

/// Liste des voyages enregistrés, avec suppression par balayage.
class TripsScreen extends StatefulWidget {
  const TripsScreen({super.key});

  @override
  State<TripsScreen> createState() => _TripsScreenState();
}

class _TripsScreenState extends State<TripsScreen> {
  final _depot = TripsRepository.instance;

  Future<void> _ouvrir(Voyage voyage) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ChecklistScreen(
          voyageur: voyage.voyageur,
          destination: voyage.destination,
          elements: voyage.elements,
        ),
      ),
    );
    // Au retour, on rafraîchit la progression affichée.
    if (mounted) setState(() {});
  }

  void _supprimer(Voyage voyage) {
    final index = _depot.voyages.indexOf(voyage);
    setState(() => _depot.supprimer(voyage));

    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text('Voyage vers ${voyage.destination.nom} supprimé'),
          action: SnackBarAction(
            label: 'Annuler',
            onPressed: () => setState(() => _depot.inserer(index, voyage)),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final voyages = _depot.voyages;

    return Scaffold(
      appBar: AppBar(title: const Text('Mes voyages')),
      body: voyages.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'Aucun voyage pour le moment.\nPlanifiez-en un depuis la fiche d\'une destination.',
                  textAlign: TextAlign.center,
                ),
              ),
            )
          : ListView.builder(
              itemCount: voyages.length,
              itemBuilder: (context, index) {
                final voyage = voyages[index];
                return Dismissible(
                  key: ObjectKey(voyage),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: Theme.of(context).colorScheme.error,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 24),
                    child: Icon(
                      Icons.delete,
                      color: Theme.of(context).colorScheme.onError,
                    ),
                  ),
                  onDismissed: (_) => _supprimer(voyage),
                  child: TripCard(
                    voyage: voyage,
                    onTap: () => _ouvrir(voyage),
                  ),
                );
              },
            ),
    );
  }
}