// Partie 2 : Null safety

// Exercice 2.1 : affichage d'une description facultative
void afficherDescription(String? description) {
  print(description?.length); // null si pas de description, sans plantage
  print(description ?? 'Pas de description');
}

// Exercice 2.2 : note client, avec un ternaire (sans if)
String texteNote(double? note) =>
    note != null ? 'Note : $note/5' : 'Pas encore noté';

// Exercice 2.3 : l'opérateur !
int longueurForcee(String? description) => description!.length;

void main() {
  // Exercice 2.1
  String? description;
  afficherDescription(description); // null, puis "Pas de description"

  description = 'Sac à dos pour ordinateur 15 pouces';
  afficherDescription(description); // la longueur, puis le texte

  // Exercice 2.2
  double? note;
  print(texteNote(note)); // Pas encore noté
  note = 4.5;
  print(texteNote(note)); // Note : 4.5/5

  // Exercice 2.3
  // ✍️ Quand description vaut null, description!.length compile mais plante à
  // l'exécution : "Null check operator used on a null value".
  // On peut utiliser ! sans risque seulement quand on est certain que la valeur
  // n'est pas nulle à cet endroit (par exemple après une vérification que Dart
  // ne peut pas suivre lui-même).
  print(longueurForcee(description)); // sans risque : description a une valeur

  // Pour voir l'erreur, décommentez la ligne suivante :
  // print(longueurForcee(null));
}
