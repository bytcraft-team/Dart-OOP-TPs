import 'Evaluable.dart';
import 'Personne.dart';

class Etudiant extends Personne with Evaluable {
  String matricule;
  String filiere;
  List<double> notes;

  Etudiant(
    String nom,
    String prenom,
    String cin,
    int age,
    this.matricule,
    this.filiere,
    this.notes,
  ) : super(nom, prenom, cin, age);

  @override
  String get role {
    return "Etudiant en $filiere";
  }

  @override
  void afficher() {
    super.afficher();
    print('matricule : $matricule , filiere : $filiere , Les notes : $notes');
  }

  void ajouterNote(double note) {
    if (note <= 20 && note >= 0) {
      notes.add(note);
    }
  }

  double calculerMoyenne() {
    double somme = notes.reduce((a, b) => a + b);
    return somme / notes.length;
  }

  String obtenirMention() {
    final moyenne = calculerMoyenne();
    if (moyenne >= 16) return "Très Bien";
    if (moyenne >= 14) return "Bien";
    if (moyenne >= 12) return "Assez Bien";
    if (moyenne >= 10)
      return "Passable";
    else
      return "Insuffisant";
  }
}

void main() {
  Etudiant e1 = Etudiant(
    'laafar',
    'aziza',
    'H130155',
    21,
    'K110014090',
    'Developpement digital',
    [17.0, 16.5, 18],
  );
  e1.afficher();
  e1.ajouterNote(10);
  e1.afficher();
  print(e1.calculerMoyenne());
  print(e1.obtenirMention());
  e1.afficherBilan();
}
