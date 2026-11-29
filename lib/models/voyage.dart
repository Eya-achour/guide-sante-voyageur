import 'checklist_item.dart';
import 'destination.dart';
import 'voyageur.dart';

/// Un voyage enregistré : qui part, où, et sa checklist.
class Voyage {
  final Voyageur voyageur;
  final Destination destination;
  final List<ChecklistItem> elements;

  Voyage({
    required this.voyageur,
    required this.destination,
    required this.elements,
  });

  int get nbCoches => elements.where((e) => e.estCoche).length;

  double get progression =>
      elements.isEmpty ? 0 : nbCoches / elements.length;
}