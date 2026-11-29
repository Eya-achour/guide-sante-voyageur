import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/toutes_destinations.dart';
import '../models/destination.dart';

class UrgencesScreen extends StatefulWidget {
  /// Destination affichée au départ (facultative).
  final Destination? destination;

  const UrgencesScreen({super.key, this.destination});

  @override
  State<UrgencesScreen> createState() => _UrgencesScreenState();
}

class _UrgencesScreenState extends State<UrgencesScreen> {
  late Destination _choisie;

  @override
  void initState() {
    super.initState();
    _choisie = widget.destination ?? toutesDestinations.first;
  }

  void _message(String texte) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(texte)));
  }

  Future<void> _appeler(String numero) async {
    final ok = await launchUrl(Uri(scheme: 'tel', path: numero));
    if (!ok && mounted) {
      _message('Impossible de lancer l\'appel');
    }
  }

  Future<void> _chercherHopital() async {
    final uri = Uri.https('www.google.com', '/maps/search/', {
      'api': '1',
      'query': 'hôpital ${_choisie.pays}',
    });
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok && mounted) {
      _message('Impossible d\'ouvrir la carte');
    }
  }

  Future<void> _ouvrirSiteOfficiel() async {
    final ok = await launchUrl(
      Uri.parse(_choisie.lienOfficiel),
      mode: LaunchMode.externalApplication,
    );
    if (!ok && mounted) {
      _message('Impossible d\'ouvrir le lien');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Urgences')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Destination',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          DropdownButton<Destination>(
            isExpanded: true,
            value: _choisie,
            items: toutesDestinations
                .map((d) => DropdownMenuItem(value: d, child: Text(d.nom)))
                .toList(),
            onChanged: (d) {
              if (d != null) setState(() => _choisie = d);
            },
          ),
          const SizedBox(height: 16),
          Text(
            'Numéros d\'urgence : ${_choisie.nom}',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          ..._choisie.urgences.entries.map(
            (e) => Card(
              child: ListTile(
                leading: const Icon(Icons.phone, color: Colors.red),
                title: Text(e.key),
                subtitle: Text(e.value),
                trailing: const Icon(Icons.call),
                onTap: () => _appeler(e.value),
              ),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _chercherHopital,
            icon: const Icon(Icons.local_hospital),
            label: const Text('Trouver un hôpital sur la carte'),
          ),
          const SizedBox(height: 8),
          TextButton.icon(
            onPressed: _ouvrirSiteOfficiel,
            icon: const Icon(Icons.open_in_new),
            label: const Text('Vérifier sur le site officiel'),
          ),
          const SizedBox(height: 16),
          const Text(
            'Information indicative : vérifiez les numéros sur les sites officiels avant de partir.',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
