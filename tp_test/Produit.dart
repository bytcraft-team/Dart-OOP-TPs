abstract class Produit {
  String id;
  String nom;
  double prix;
  int stock;
  String description;

  Produit({
    required this.id,
    required this.nom,
    required this.prix,
    this.stock = 0,
    this.description = "",
  });

  String afficherDetails();
}

