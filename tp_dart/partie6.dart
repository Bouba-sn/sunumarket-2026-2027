// Partie 6 : Mini-projet, le panier SunuMarket en console
import 'catalogue.dart';
import 'partie4.dart' show totalLigne, convertirEnFcfa, formaterPrix;
import 'partie5.dart' show fraisLivraison, reductionPromo;

// Retourne le produit du catalogue, ou null s'il n'existe pas.
Map<String, dynamic>? trouverProduit(int id) {
  for (final produit in catalogue) {
    if (produit['id'] == id) {
      return produit;
    }
  }
  return null;
}

void ajouterAuPanier(Map<int, int> panier, int idProduit, {int quantite = 1}) {
  if (trouverProduit(idProduit) == null) {
    print('Produit introuvable');
    return;
  }
  panier[idProduit] = (panier[idProduit] ?? 0) + quantite;
}

void retirerDuPanier(Map<int, int> panier, int idProduit) {
  final int? quantite = panier[idProduit];
  if (quantite == null) {
    return; // le produit n'est pas dans le panier
  }
  if (quantite <= 1) {
    panier.remove(idProduit);
  } else {
    panier[idProduit] = quantite - 1;
  }
}

double sousTotal(Map<int, int> panier) {
  double total = 0;
  for (final ligne in panier.entries) {
    final produit = trouverProduit(ligne.key);
    if (produit != null) {
      total += totalLigne(produit['price'], ligne.value);
    }
  }
  return total;
}

void afficherRecu(Map<int, int> panier, {String? codePromo}) {
  print('==== Reçu SunuMarket ====');
  for (final ligne in panier.entries) {
    final produit = trouverProduit(ligne.key);
    if (produit != null) {
      final montant = totalLigne(produit['price'], ligne.value);
      print('${produit['title']} x${ligne.value} : ${formaterPrix(montant)}');
    }
  }

  final double avantReduction = sousTotal(panier);
  print('Sous-total : ${formaterPrix(avantReduction)}');

  double reduction = 0;
  if (codePromo != null) {
    reduction = reductionPromo(codePromo, avantReduction);
    // Une réduction ne peut pas dépasser le sous-total (cas de SUNU5).
    if (reduction > avantReduction) {
      reduction = avantReduction;
    }
    if (reduction > 0) {
      print('Réduction ($codePromo) : -${formaterPrix(reduction)}');
    }
  }

  // La livraison se calcule sur le montant après réduction.
  // Un panier vide ne paie pas de livraison.
  final double apresReduction = avantReduction - reduction;
  final double livraison =
      panier.isEmpty ? 0.0 : fraisLivraison(apresReduction);
  print('Livraison : ${livraison == 0 ? 'offerte' : formaterPrix(livraison)}');

  final double total = apresReduction + livraison;
  print('Total : ${formaterPrix(total)} soit ${convertirEnFcfa(total)} FCFA');
  print('=========================');
}

void main() {
  final Map<int, int> panier = {};

  ajouterAuPanier(panier, 1);
  ajouterAuPanier(panier, 2, quantite: 3);
  ajouterAuPanier(panier, 5, quantite: 2);
  ajouterAuPanier(panier, 5); // 3e disque dur
  retirerDuPanier(panier, 5);
  ajouterAuPanier(panier, 42); // Produit introuvable
  afficherRecu(panier, codePromo: 'TABASKI');

  // Bonus : les 3 produits les moins chers (on trie une copie)
  final List<Map<String, dynamic>> copie = List.from(catalogue);
  copie.sort((a, b) => (a['price'] as double).compareTo(b['price'] as double));
  print('Les 3 produits les moins chers :');
  for (final p in copie.take(3)) {
    print('${p['title']} : ${formaterPrix(p['price'])}');
  }
}
