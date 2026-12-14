// Partie 1 : Variables, types et constantes

void main() {
  // Exercice 1.1 : fiche produit avec types explicites
  String titre = 'Fjallraven Backpack';
  double prix = 109.95;
  int stock = 12;
  bool enPromo = true;
  print('$titre : $prix € ($stock en stock)');

  // Exercice 1.2 : inférence de type avec var
  // (dans un bloc { } pour pouvoir réutiliser les mêmes noms)
  {
    var titre = 'Fjallraven Backpack';
    var prix = 109.95;
    var stock = 12;
    var enPromo = true;
    print('$titre, $prix, $stock, $enPromo');

    // ✍️ prix = 'cher';
    // Erreur à la compilation : "A value of type 'String' can't be assigned
    // to a variable of type 'double'". Avec var, Dart déduit le type à partir
    // de la première valeur (ici double) et ce type ne change plus ensuite.
  }

  // Exercice 1.3 : const ou final ?
  // ✍️ nomApp : const, car le nom est connu dès la compilation et ne change pas.
  const String nomApp = 'SunuMarket';
  // ✍️ tauxFcfa : const, car la parité est fixe et connue dès la compilation.
  const double tauxFcfa = 655.957;
  // ✍️ dateCommande : final, car elle ne change plus après son affectation,
  // mais sa valeur n'est connue qu'à l'exécution. Elle ne peut pas être const
  // puisque DateTime.now() est calculé au moment où le programme tourne.
  final DateTime dateCommande = DateTime.now();
  print('$nomApp, commande du $dateCommande');

  // Exercice 1.4 : prix en FCFA
  final int prixFcfa = (prix * tauxFcfa).round();
  print('Prix : $prix € soit $prixFcfa FCFA');

  // Exercice 1.5 : étiquette multiligne
  print('''
==== $nomApp ====
$titre
Prix : $prix €
En promo : $enPromo
====================''');
}
