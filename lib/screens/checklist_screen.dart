import 'package:flutter/material.dart';

import '../models/checklist_item.dart';
import '../models/destination.dart';
import '../models/voyageur.dart';
import '../widgets/checklist_tile.dart';
import '../widgets/progress_header.dart';
import 'package:share_plus/share_plus.dart';

/// Écran de la checklist : éléments groupés par catégorie, avec progression.
class ChecklistScreen extends StatefulWidget {
  final Voyageur voyageur;
  final Destination destination;
  final List<ChecklistItem> elements;

  const ChecklistScreen({
    super.key,
    required this.voyageur,
    required this.destination,
    required this.elements,
  });

  @override
  State<ChecklistScreen> createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen> {
  int get _nbCoches => widget.elements.where((e) => e.estCoche).length;

  void _changer(ChecklistItem item, bool valeur) {
    setState(() => item.estCoche = valeur);
  }
    String _texteAPartager() {
    final categories = <String, List<ChecklistItem>>{};
    for (final element in widget.elements) {
      categories.putIfAbsent(element.categorie, () => []).add(element);
    }

    final lignes = <String>[
      'Checklist santé : ${widget.destination.nom}',
      '${widget.voyageur.nom} · ${widget.voyageur.dureeSejour} jours',
      '',
    ];
    for (final entree in categories.entries) {
      lignes.add(entree.key);
      for (final item in entree.value) {
        lignes.add('${item.estCoche ? '[x]' : '[ ]'} ${item.libelle}');
      }
      lignes.add('');
    }
    lignes.add('$_nbCoches / ${widget.elements.length} éléments prêts');
    lignes.add('Information indicative : consultez un médecin avant de voyager.');
    return lignes.join('\n');
  }

  Future<void> _partager() async {
    await SharePlus.instance.share(
      ShareParams(
        text: _texteAPartager(),
        subject: 'Checklist santé : ${widget.destination.nom}',
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    // Regroupe les éléments par catégorie, en gardant l'ordre.
    final categories = <String, List<ChecklistItem>>{};
    for (final element in widget.elements) {
      categories.putIfAbsent(element.categorie, () => []).add(element);
    }

    return Scaffold(
        appBar: AppBar(
        title: Text('Checklist : ${widget.destination.nom}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            tooltip: 'Partager la checklist',
            onPressed: _partager,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '${widget.voyageur.nom} · ${widget.voyageur.dureeSejour} jours',
              ),
            ),
          ),
          ProgressHeader(
            coches: _nbCoches,
            total: widget.elements.length,
          ),
          Expanded(
            child: ListView(
              children: [
                for (final entree in categories.entries) ...[
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
                    child: Text(
                      entree.key,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                    ),
                  ),
                  for (final item in entree.value)
                    ChecklistTile(
                      item: item,
                      onChanged: (valeur) => _changer(item, valeur),
                    ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}