abstract class Personne {
  String nom;
  String prenom;
  String cin;
  int age;

  Personne(this.nom, this.prenom, this.cin, this.age);

  //retourne le nom complet :
  String get nomComplet {
    return '$prenom $nom';
  }



   String get role;

   void afficher() {
    print('Nom : $nomComplet , CIN : $cin , Age : $age , role : $role ');
  }
}
