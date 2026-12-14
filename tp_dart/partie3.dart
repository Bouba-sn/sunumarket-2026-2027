// Partie 3 : Les lists et les maps
import 'catalogue.dart';

void main() {
  // Exercice 3.1 : les catégories
  List<String> categories = [
    'electronics',
    'jewelery',
    "men's clothing",
    "women's clothing",
  ];
  print('Nombre de catégories : ${categories.length}');
  print('Première : ${categories.first}');
  print('Dernière : ${categories.last}');
  categories.add('alimentation');
  print('Contient jewelery ? ${categories.contains('jewelery')}');
  categories.remove("women's clothing");
  print('Liste finale : $categories');

  // Exercice 3.2 : un produit sous forme de map
  // Map.from fait une copie : le catalogue d'origine n'est pas modifié.
  Map<String, dynamic> produit = Map.from(catalogue[0]);
  print('${produit['title']} : ${produit['price']} €');
  produit['price'] = 99.95;
  produit['stock'] = 12;
  print('Clé description ? ${produit.containsKey('description')}');
  for (final paire in produit.entries) {
    print('${paire.key} -> ${paire.value}');
  }

  // Exercice 3.3 : afficher le catalogue
  for (int i = 0; i < catalogue.length; i++) {
    final p = catalogue[i];
    final double prix = p['price'];
    print('${i + 1}. ${p['title']} : ${prix.toStringAsFixed(2)} €');
  }

  // Exercice 3.4 : l'opérateur spread
  final nouveautes = [
    {'id': 7, 'title': 'Rain Jacket Women', 'price': 39.99, 'category': "women's clothing", 'rating': 3.8},
    {'id': 8, 'title': 'Silver Ring', 'price': 10.99, 'category': 'jewelery', 'rating': 3.0},
  ];
  final List<Map<String, dynamic>> catalogueComplet = [
    ...nouveautes,
    ...catalogue,
  ];
  print('Taille du catalogue complet : ${catalogueComplet.length}');
}
