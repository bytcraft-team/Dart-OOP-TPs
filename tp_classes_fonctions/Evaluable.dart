import 'Etudiant.dart';
import 'Personne.dart';

mixin Evaluable on Personne {
  void afficherBilan() {
    if (this is Etudiant) {
      var etudiant = this as Etudiant;
    

      print('Bilan : moyenne = ${etudiant.calculerMoyenne()} , mention = ${etudiant.obtenirMention()}');
    }
  }
}
