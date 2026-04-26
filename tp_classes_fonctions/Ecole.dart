import 'Etudiant.dart';
import 'Professeur.dart';

class Ecole {
  List<Etudiant> etudiants;
  List<Professeur> professeurs;
  Ecole(this.etudiants, this.professeurs);

  void ajouterEtudiant(Etudiant e) {
    if (!etudiants.contains(e.matricule)) {
      etudiants.add(e);
      print("L'étudiant ${e.nom} a été ajouté");
    } else {
      print("le matricule déjà utilisé!!");
    }
  }

  void ajouterProfesseur(Professeur p) {
    if (!professeurs.contains(p.cin)) {
      professeurs.add(p);
      print("le professeur ${p.nom} a été ajouté ");
    } else {
      print("Cin déjà utilisé");
    }
  }

  void supprimerEtudiant(String matricule) {
    etudiants.removeWhere((etudiant) => etudiant.matricule == matricule);
  }

  String? rechercherEtudiant(String nom) {
    Etudiant e;
    for (e in etudiants) {
      if (e.nom == nom) {
        return "${e.prenom} ${e.nom}";
      }
    }
    return null;
  }

  void afficherEtudiants() {
    etudiants.forEach((e) => print("${e.nom}, ${e.prenom}"));
  }
}

void main() {
  List<Etudiant> listeEtudiants = [
    Etudiant(
      "Alami",
      "Sara",
      "K12345",
      20,
      "2026-001",
      "Développement Mobile",
      [15.5, 17.0, 14.0],
    ),

    Etudiant(
      "Bennani",
      "Amine",
      "BB9876",
      21,
      "2026-002",
      "Intelligence Artificielle",
      [10.0, 12.5, 11.0],
    ),

    Etudiant("Idrissi", "Laila", "C44552", 19, "2026-003", "Cyber Sécurité", [
      18.0,
      19.0,
      16.5,
    ]),

    Etudiant(
      "Zahiri",
      "Yassine",
      "D11223",
      22,
      "2026-004",
      "Développement Mobile",
      [8.0, 9.5, 7.0],
    ),
  ];

  List<Professeur> listeProfesseurs = [
    Professeur("Alami", "Ahmed", "AB1234", 45, "Informatique", 9500.0, [
      "Dart",
      "Flutter",
      "Mobile Development",
    ]),

    Professeur("Bennani", "Karim", "CD5678", 52, "Mathématiques", 11000.0, [
      "Algèbre",
      "Analyse",
      "Statistiques",
    ]),

    Professeur(
      "Hassani",
      "Fatima",
      "EF9012",
      38,
      "Intelligence Artificielle",
      12500.0,
      ["Machine Learning", "Python", "Data Science"],
    ),

    Professeur("Mansouri", "Omar", "GH3456", 30, "Réseaux", 8800.0, [
      "CCNA",
      "Sécurité",
      "Linux",
    ]),
  ];
  Ecole E1 = Ecole(listeEtudiants, listeProfesseurs);

  E1.afficherEtudiants();
  print(E1.rechercherEtudiant("Alami"));
}
