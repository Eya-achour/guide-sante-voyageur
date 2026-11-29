import '../data/checklist_data.dart';
import '../models/checklist_item.dart';
import '../models/destination.dart';
import '../models/voyageur.dart';
import '../models/voyage.dart';

class TripsRepository {
  static final TripsRepository instance = TripsRepository._();
  TripsRepository._();
  
  final List<Voyage> _voyages = [];

  List<Voyage> get voyages => List.unmodifiable(_voyages);

  void ajouter(Voyage voyage) => _voyages.add(voyage);

  void supprimer(Voyage voyage) => _voyages.remove(voyage);

  void inserer(int index, Voyage voyage) => _voyages.insert(index, voyage);

  /// Vrai si l'un des risques de la destination contient un des mots-clés.
  bool _risqueContient(Destination destination, List<String> motsCles) {
    return destination.risques.any((risque) {
      final nom = risque.nom.toLowerCase();
      return motsCles.any((mot) => nom.contains(mot));
    });
  }

  /// Construit la checklist adaptée au voyageur et à la destination.
  List<ChecklistItem> genererChecklist(
    Voyageur voyageur,
    Destination destination,
  ) {
    final risqueMoustiques = _risqueContient(destination, [
      'paludisme',
      'dengue',
      'zika',
      'chikungunya',
      'moustique',
    ]);
    final risqueEau = _risqueContient(destination, [
      'eau et aliments',
      'diarrh',
      'choléra',
    ]);

    final resultat = <ChecklistItem>[];

    for (final modele in modelesTrousse) {
      final concerne = modele.pourTous ||
          (modele.siEnceinte && voyageur.estEnceinte) ||
          (modele.siMaladieChronique && voyageur.aMaladieChronique) ||
          (modele.siAllergies && voyageur.aAllergies) ||
          (modele.siAventure && voyageur.typeVoyage == TypeVoyage.aventure) ||
          (modele.siRisqueMoustiques && risqueMoustiques) ||
          (modele.siRisqueEau && risqueEau) ||
          (modele.dureeMin > 0 && voyageur.dureeSejour >= modele.dureeMin);

      if (concerne) {
        resultat.add(
          ChecklistItem(
            id: modele.id,
            libelle: modele.libelle,
            categorie: modele.categorie,
          ),
        );
      }
    }

    return resultat;
  }
}