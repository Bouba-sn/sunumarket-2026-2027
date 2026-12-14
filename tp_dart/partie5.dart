// Partie 5 : Les structures de contrôle
import 'catalogue.dart';

// Exercice 5.1 : badge de prix
String badgePrix(double prix) {
  if (prix < 20) {
    return 'Petit prix';
  } else if (prix < 100) {
    return 'Prix moyen';
  } else {
    return 'Premium';
  }
}

// Exercice 5.2 : frais de livraison (ternaire)
double fraisLivraison(double totalPanier) => totalPanier >= 50 ? 0.0 : 5.0;

// Exercice 5.4 : codes promo (switch / case)
double reductionPromo(String code, double sousTotal) {
  switch (code) {
    case 'BIENVENUE':
      return sousTotal * 0.10;
    case 'TABASKI':
      return sousTotal * 0.20;
    case 'SUNU5':
      return 5.0;
    default:
      print('Code promo invalide');
      return 0.0;
  }
}

void main() {
  // 5.1
  for (final p in catalogue) {
    print('${p['title']} : ${badgePrix(p['price'])}');
  }

  // 5.2
  print(fraisLivraison(30)); // 5.0
  print(fraisLivraison(120)); // 0.0

  // 5.3 : boucle for classique
  for (int i = 0; i < catalogue.length; i++) {
    print('${i + 1}. ${catalogue[i]['title']}');
  }

  // 5.3 : boucle for-in
  int compteur = 0;
  for (final p in catalogue) {
    if (p['rating'] >= 4) {
      compteur++;
    }
  }
  print('Produits notés 4 ou plus : $compteur'); // 3

  // 5.3 : boucle while
  int stock = 5;
  while (stock >= 2) {
    stock -= 2;
    print('Stock restant : $stock');
  }
  print('Rupture de stock');

  // 5.4
  print(reductionPromo('BIENVENUE', 100)); // 10.0
  print(reductionPromo('TABASKI', 100)); // 20.0
  print(reductionPromo('SUNU5', 100)); // 5.0
  print(reductionPromo('NOEL', 100)); // Code promo invalide, puis 0.0
}
