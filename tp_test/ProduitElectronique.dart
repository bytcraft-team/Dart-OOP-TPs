import 'Produit.dart';

class ProduitElectronique extends Produit {
  int garantieMois;

  ProduitElectronique({
    required String id,
    required String nom,
    required double prix,
    int stock = 0,
    String description = "",
    required this.garantieMois,
  }) : super(
         id: id,
         nom: nom,
         prix: prix,
         stock: stock,
         description: description,
       );

  @override
  String afficherDetails() {
    return "Id : $id , nom : $nom , prix : $prix , stock : $stock , description : $description , garantieMois : $garantieMois";
  }

  static ProduitElectronique smartphone(
    String id,
    String nom,
    double prix, {
    int garantieMois = 12,
  }) {
    return ProduitElectronique(
      id: id,
      nom: nom,
      prix: prix,
      garantieMois: garantieMois,
    );
  }
}

void main() {
  List<ProduitElectronique> produits = [
    ProduitElectronique(
      id: "1",
      nom: "PC Portable",
      prix: 7500,
      stock: 5,
      garantieMois: 24,
    ),
    ProduitElectronique(id: "2", nom: "Souris", prix: 150, garantieMois: 6),
    ProduitElectronique.smartphone("3", "iPhone 15", 12000),
  ];
  List<ProduitElectronique> newProduits = produits
      .where((p) => p.prix < 500)
      .toList();

  newProduits.forEach((p) => print("${p.nom} : ${p.prix}"));

  List<ProduitElectronique> produitSup = produits
      .where((p) => p.stock > 0)
      .toList();
  produitSup.forEach((p) => print("${p.nom} : ${p.stock}"));
  print(produits[2].afficherDetails());
}
