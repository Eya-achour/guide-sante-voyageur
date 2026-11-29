import 'checklist_screen.dart';
import 'package:flutter/material.dart';

import '../data/toutes_destinations.dart';
import '../models/destination.dart';
import '../models/voyageur.dart';
import '../services/trips_repository.dart';
import '../models/voyage.dart';

/// Écran de planification : le voyageur renseigne son profil
/// et l'application génère sa checklist.
class TripPlannerScreen extends StatefulWidget {
  /// Destination déjà choisie (par exemple depuis la fiche d'un pays).
  final Destination? destination;

  const TripPlannerScreen({super.key, this.destination});

  @override
  State<TripPlannerScreen> createState() => _TripPlannerScreenState();
}

class _TripPlannerScreenState extends State<TripPlannerScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nomController = TextEditingController();
  final _dureeController = TextEditingController(text: '7');

  Destination? _destination;
  TypeVoyage _typeVoyage = TypeVoyage.tourisme;
  bool _estEnceinte = false;
  bool _aAllergies = false;
  bool _aMaladieChronique = false;

  @override
  void initState() {
    super.initState();
    _destination = widget.destination;
  }

  @override
  void dispose() {
    _nomController.dispose();
    _dureeController.dispose();
    super.dispose();
  }

  String _libelleType(TypeVoyage type) {
    return switch (type) {
      TypeVoyage.tourisme => 'Tourisme',
      TypeVoyage.affaires => 'Affaires',
      TypeVoyage.aventure => 'Aventure',
    };
  }

    void _valider() {
    if (!_formKey.currentState!.validate()) return;

    final voyageur = Voyageur(
      nom: _nomController.text.trim(),
      dureeSejour: int.parse(_dureeController.text.trim()),
      typeVoyage: _typeVoyage,
      estEnceinte: _estEnceinte,
      aAllergies: _aAllergies,
      aMaladieChronique: _aMaladieChronique,
    );

    final checklist = TripsRepository.instance.genererChecklist(
      voyageur,
      _destination!,
    );

    TripsRepository.instance.ajouter(
      Voyage(
        voyageur: voyageur,
        destination: _destination!,
        elements: checklist,
      ),
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ChecklistScreen(
          voyageur: voyageur,
          destination: _destination!,
          elements: checklist,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Planifier mon voyage')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: _nomController,
                decoration: const InputDecoration(
                  labelText: 'Nom du voyageur',
                  border: OutlineInputBorder(),
                ),
                validator: (valeur) {
                  if (valeur == null || valeur.trim().isEmpty) {
                    return 'Entrez un nom';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<Destination>(
                initialValue: _destination,
                decoration: const InputDecoration(
                  labelText: 'Destination',
                  border: OutlineInputBorder(),
                ),
                items: toutesDestinations                
                    .map(
                      (d) => DropdownMenuItem<Destination>(
                        value: d,
                        child: Text(d.nom),
                      ),
                    )
                    .toList(),
                onChanged: (valeur) => setState(() => _destination = valeur),
                validator: (valeur) =>
                    valeur == null ? 'Choisissez une destination' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _dureeController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Durée du séjour (jours)',
                  border: OutlineInputBorder(),
                ),
                validator: (valeur) {
                  final jours = int.tryParse(valeur?.trim() ?? '');
                  if (jours == null || jours < 1 || jours > 365) {
                    return 'Entrez un nombre de jours entre 1 et 365';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              Text(
                'Type de voyage',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              RadioGroup<TypeVoyage>(
                groupValue: _typeVoyage,
                onChanged: (valeur) {
                  if (valeur != null) setState(() => _typeVoyage = valeur);
                },
                child: Column(
                  children: TypeVoyage.values
                      .map(
                        (type) => RadioListTile<TypeVoyage>(
                          value: type,
                          title: Text(_libelleType(type)),
                        ),
                      )
                      .toList(),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Votre situation',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              CheckboxListTile(
                value: _estEnceinte,
                title: const Text('Enceinte'),
                onChanged: (v) => setState(() => _estEnceinte = v ?? false),
              ),
              CheckboxListTile(
                value: _aAllergies,
                title: const Text('Allergies'),
                onChanged: (v) => setState(() => _aAllergies = v ?? false),
              ),
              CheckboxListTile(
                value: _aMaladieChronique,
                title: const Text('Maladie chronique'),
                onChanged: (v) =>
                    setState(() => _aMaladieChronique = v ?? false),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _valider,
                  child: const Text('Créer ma checklist'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}