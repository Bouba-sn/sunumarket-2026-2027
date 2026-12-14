// Partie 4 : Les fonctions
import 'catalogue.dart';

// Exercice 4.1
double totalLigne(double prix, int quantite) {
  return prix * quantite;
}

// Exercice 4.2 : fonction fléchée
int convertirEnFcfa(double prix) => (prix * 655.957).round();

// Exercice 4.3 : paramètres nommés avec valeur par défaut
String formaterPrix(double montant, {String devise = '€', int decimales = 2}) {
  return '${montant.toStringAsFixed(decimales)} $devise';
}

// Exercice 4.4 : required
double appliquerRemise({required double prix, double pourcentage = 10}) {
  return prix * (1 - pourcentage / 100);
}
// ✍️ appliquerRemise() sans argument ne compile pas : le paramètre nommé
// "prix" est marqué required, il est donc obligatoire.

// Exercice 4.5 : paramètre positionnel optionnel
String messageBienvenue(String prenom, [String? ville]) {
  return ville == null
      ? 'Bienvenue sur SunuMarket, $prenom !'
      : 'Bienvenue sur SunuMarket, $prenom de $ville !';
}

// Exercice 4.6 : fonction qui reçoit le critère en argument
List<Map<String, dynamic>> filtrer(
  List<Map<String, dynamic>> produits,
  bool Function(Map<String, dynamic>) critere,
) {
  return produits.where(critere).toList();
}

void main() {
  // 4.1
  print(totalLigne(22.3, 3).toStringAsFixed(2)); // 66.90

  // 4.2
  print(convertirEnFcfa(109.95)); // 72122

  // 4.3
  print(formaterPrix(22.3)); // 22.30 €
  print(formaterPrix(14628, devise: 'FCFA', decimales: 0)); // 14628 FCFA

  // 4.4
  print(appliquerRemise(prix: 64.0).toStringAsFixed(2)); // 57.60
  print(appliquerRemise(prix: 55.99, pourcentage: 20).toStringAsFixed(2)); // 44.79

  // 4.5
  print(messageBienvenue('Awa'));
  print(messageBienvenue('Awa', 'Thiès'));

  // 4.6 : where, map, fold
  final moinsDe100 = catalogue.where((p) => p['price'] < 100);
  for (final p in moinsDe100) {
    print(p['title']);
  }

  final titres = catalogue
      .map((p) => (p['title'] as String).toUpperCase())
      .toList();
  print(titres);

  final double total =
      catalogue.fold(0.0, (somme, p) => somme + (p['price'] as double));
  print('Valeur totale : ${formaterPrix(total)}'); // 1056.24 €
  print('Prix moyen : ${formaterPrix(total / catalogue.length)}'); // 176.04 €

  final electronique =
      filtrer(catalogue, (p) => p['category'] == 'electronics');
  print('Electronics : ${electronique.map((p) => p['title']).toList()}');

  final bienNotes = filtrer(catalogue, (p) => p['rating'] >= 4);
  print('Note >= 4 : ${bienNotes.map((p) => p['title']).toList()}');
}
