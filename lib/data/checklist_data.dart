/// Un élément de la trousse de voyage, avec les conditions
/// qui décident s'il s'applique à un voyageur.
class ModeleElement {
  final String id;
  final String libelle;
  final String categorie;

  /// Vrai si l'élément concerne tout le monde.
  final bool pourTous;

  /// Conditions liées au profil du voyageur.
  final bool siEnceinte;
  final bool siMaladieChronique;
  final bool siAllergies;
  final bool siAventure;

  /// Conditions liées à la destination.
  final bool siRisqueMoustiques;
  final bool siRisqueEau;

  /// Durée minimale du séjour en jours (0 = pas de condition).
  final int dureeMin;

  const ModeleElement({
    required this.id,
    required this.libelle,
    required this.categorie,
    this.pourTous = false,
    this.siEnceinte = false,
    this.siMaladieChronique = false,
    this.siAllergies = false,
    this.siAventure = false,
    this.siRisqueMoustiques = false,
    this.siRisqueEau = false,
    this.dureeMin = 0,
  });
}

const String catMedicaments = 'Médicaments';
const String catHygiene = 'Hygiène';
const String catProtection = 'Protection';
const String catDocuments = 'Documents';

const List<ModeleElement> modelesTrousse = [
  // ----- Médicaments -----
  ModeleElement(
    id: 'med_premiers_soins',
    libelle: 'Trousse de premiers soins (pansements, compresses, désinfectant)',
    categorie: catMedicaments,
    pourTous: true,
  ),
  ModeleElement(
    id: 'med_pharmacie_courante',
    libelle: 'Médicaments courants de la pharmacie familiale, choisis avec un pharmacien',
    categorie: catMedicaments,
    pourTous: true,
  ),
  ModeleElement(
    id: 'med_rehydratation',
    libelle: 'Sachets de réhydratation orale',
    categorie: catMedicaments,
    pourTous: true,
  ),
  ModeleElement(
    id: 'med_thermometre',
    libelle: 'Thermomètre',
    categorie: catMedicaments,
    pourTous: true,
  ),
  ModeleElement(
    id: 'med_traitement',
    libelle: 'Traitement habituel avec ordonnance, en quantité suffisante pour tout le séjour plus une marge',
    categorie: catMedicaments,
    siMaladieChronique: true,
  ),
  ModeleElement(
    id: 'med_allergies',
    libelle: 'Liste de vos allergies et traitements prescrits par votre médecin',
    categorie: catMedicaments,
    siAllergies: true,
  ),

  // ----- Hygiène -----
  ModeleElement(
    id: 'hyg_gel',
    libelle: 'Gel hydroalcoolique',
    categorie: catHygiene,
    pourTous: true,
  ),
  ModeleElement(
    id: 'hyg_savon',
    libelle: 'Savon et lingettes',
    categorie: catHygiene,
    pourTous: true,
  ),
  ModeleElement(
    id: 'hyg_perso',
    libelle: 'Produits d\'hygiène personnelle (brosse à dents, mouchoirs...)',
    categorie: catHygiene,
    pourTous: true,
  ),
  ModeleElement(
    id: 'hyg_eau',
    libelle: 'Bouteille d\'eau réutilisable ou moyen de rendre l\'eau potable',
    categorie: catHygiene,
    siRisqueEau: true,
  ),
  ModeleElement(
    id: 'hyg_reserve',
    libelle: 'Réserve supplémentaire de produits d\'hygiène',
    categorie: catHygiene,
    dureeMin: 15,
  ),

  // ----- Protection -----
  ModeleElement(
    id: 'pro_solaire',
    libelle: 'Crème solaire, chapeau et lunettes de soleil',
    categorie: catProtection,
    pourTous: true,
  ),
  ModeleElement(
    id: 'pro_vetements',
    libelle: 'Vêtements adaptés au climat et chaussures confortables',
    categorie: catProtection,
    pourTous: true,
  ),
  ModeleElement(
    id: 'pro_repulsif',
    libelle: 'Répulsif anti-moustiques',
    categorie: catProtection,
    siRisqueMoustiques: true,
  ),
  ModeleElement(
    id: 'pro_moustiquaire',
    libelle: 'Moustiquaire',
    categorie: catProtection,
    siRisqueMoustiques: true,
  ),
  ModeleElement(
    id: 'pro_nature',
    libelle: 'Vêtements couvrants et chaussures fermées pour les sorties en nature',
    categorie: catProtection,
    siAventure: true,
  ),

  // ----- Documents -----
  ModeleElement(
    id: 'doc_identite',
    libelle: 'Passeport ou pièce d\'identité',
    categorie: catDocuments,
    pourTous: true,
  ),
  ModeleElement(
    id: 'doc_assurance',
    libelle: 'Assurance voyage avec rapatriement',
    categorie: catDocuments,
    pourTous: true,
  ),
  ModeleElement(
    id: 'doc_vaccination',
    libelle: 'Carnet de vaccination et certificats exigés',
    categorie: catDocuments,
    pourTous: true,
  ),
  ModeleElement(
    id: 'doc_urgences',
    libelle: 'Numéros d\'urgence et coordonnées de l\'ambassade ou du consulat',
    categorie: catDocuments,
    pourTous: true,
  ),
  ModeleElement(
    id: 'doc_copies',
    libelle: 'Copies papier et numériques des documents importants',
    categorie: catDocuments,
    pourTous: true,
  ),
  ModeleElement(
    id: 'doc_ordonnances',
    libelle: 'Ordonnances et lettre du médecin pour vos traitements',
    categorie: catDocuments,
    siMaladieChronique: true,
  ),
  ModeleElement(
    id: 'doc_grossesse',
    libelle: 'Carnet de suivi de grossesse et avis médical avant le départ',
    categorie: catDocuments,
    siEnceinte: true,
  ),
];