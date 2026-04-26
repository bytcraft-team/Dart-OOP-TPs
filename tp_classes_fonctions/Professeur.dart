import 'Personne.dart';

class Professeur extends Personne {
  String specialite;
  double salaire;
  List<String> matieres;

  Professeur(
    String nom,
    String prenom,
    String cin,
    int age,
    this.specialite,
    this.salaire,
    this.matieres,
  ) : super(nom, prenom, cin, age);



  @override
  String get role {
    return 'Professeur $specialite';
  }

  @override
  void afficher() {
    super.afficher();
    print(
      "specialite : $specialite , salaire : $salaire , Les matieres : $matieres",
    );
  }

  void ajouterMatiere(String m) {
    if (!matieres.contains(m)) {
      matieres.add(m);
    } else {
      print('le matiere déjà existe dans la liste');
    }
  }

  void augmenterSalaire(double pourcentage) {
    salaire = salaire + (salaire * (pourcentage / 100));
    print(
      'Le salaire a été augmenté de $pourcentage% . Le nouveau salaire est : $salaire',
    );
  }
}

void main() {
  Professeur prof1 = Professeur(
    "Alami",
    "Ahmed",
    "AB12345",
    45,
    "Informatique",
    8500.0,
    ["Dart", "Flutter", "Java"],
  );

  prof1.afficher();
  prof1.ajouterMatiere('Dart');
  prof1.augmenterSalaire(10);
}
