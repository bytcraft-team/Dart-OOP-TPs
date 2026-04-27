class Film {
  String titre;
  String realisateur;
  int annee;
  double note;
  String genre;
  int duree;
  bool estDisponible;

  Film(
    this.titre,
    this.realisateur,
    this.annee,
    this.note,
    this.genre,
    this.duree,
    this.estDisponible,
  );

  List<Film> films = [];

  void afficherFilmDisponible() {
    List<Film> filmsDisponible = films
        .where((f) => f.estDisponible = true)
        .toList();

    filmsDisponible.forEach((f) => print("${f.titre} : ${f.realisateur}"));
  }
}

void main() {
  List<Film> catalogue = [
    Film('Inception', 'Nolan', 2010, 8.8, 'SF', 148, true),
    Film('Parasite', 'Bong', 2019, 8.6, 'Thriller', 132, true),
    Film('Interstellar', 'Nolan', 2014, 8.6, 'SF', 169, false),
    Film('The Dark Knight', 'Nolan', 2008, 9.0, 'Action', 152, true),
    Film('Pulp Fiction', 'Tarantino', 1994, 8.9, 'Crime', 154, true),
    Film('Matrix', 'Wachowski', 1999, 8.7, 'SF', 136, false),
    Film('Joker', 'Phillips', 2019, 8.4, 'Drame', 122, true),
    Film('Avengers Endgame', 'Russo', 2019, 8.4, 'Action', 181, true),
    Film('Dune', 'Villeneuve', 2021, 8.0, 'SF', 155, true),
    Film('Tenet', 'Nolan', 2020, 7.4, 'Action', 150, false),
  ];

  //Affichez uniquement les titres de tous les films disponibles (estDisponible == true):
  var filmsDisponible = catalogue
      .where((f) => f.estDisponible == true)
      .toList();
  filmsDisponible.forEach((f) => print("${f.titre} : ${f.realisateur}"));

  print('------------------------------------------------------------------');

  //Filtrez les films du genre 'SF' avec une note supérieure à 8.5 et affichez leur titre + note :

  print("les films  de genre 'SF' : ");

  var filmFiltrer = catalogue
      .where((f) => f.genre == 'SF' && f.note > 8.5)
      .toList();

  filmFiltrer.forEach(
    (f) => print("${f.titre} : genre ${f.genre} , note : ${f.note}"),
  );

  //Triez le catalogue par note décroissante et affichez le top 3 :
  print('------------------------------------------------------------------');

  catalogue.sort((a, b) => b.note.compareTo(a.note));
  catalogue.take(3).forEach((f) => print("${f.titre} : ${f.note}"));

  //Calculez la durée moyenne de tous les films avec fold() :
  print('------------------------------------------------------------------');

  double dureeMoyenne = catalogue.fold(
    0,
    (somme, f) => (somme + f.duree) / catalogue.length,
  );
  print("la durée moyenne des films : $dureeMoyenne");

  //T'rouvez le film le plus long  avec reduce() :
  print('------------------------------------------------------------------');
  Film filmLong = catalogue.reduce((a, b) => a.duree > b.duree ? a : b);

  print("le film le plus long :  ${filmLong.titre} : durée ${filmLong.duree}");

  //Trouver le film le plus court :

  Film filmCourt = catalogue.reduce((a, b) => a.duree < b.duree ? a : b);
  print("le film le plus court : ${filmCourt.titre} : ${filmCourt.duree}");

  //Groupez les films par réalisateur : affichez le nombre de films par réalisateur :

  print('------------------------------------------------------------------');

  Set<String> realisateurs = catalogue.map((f) => f.realisateur).toSet();

  realisateurs.forEach((r) {
    int nbrFilms = catalogue.where((f) => f.realisateur == r).length;
    print("$r : $nbrFilms");
  });

  //Groupez les films par réalisateur : affichez les titres de films par réalisateur :
  print('------------------------------------------------------------------');

  realisateurs.forEach((r) {
    String titre = catalogue
        .where((f) => f.realisateur == r)
        .map((f) => f.titre)
        .toString();
    print("$r : $titre");
  });

  //Calculez la note moyenne des films disponibles uniquement :
  print('------------------------------------------------------------------');

  List<double> notesDisp = filmsDisponible.map((f) => f.note).toList();
  double moyNotes = notesDisp.reduce((a, b) => a + b) / notesDisp.length;
  print("la note moyenne des films disponibles : $moyNotes");

  //Vérifiez avec any() si un film de 2019 a une note supérieure à 9.0 :
  print('------------------------------------------------------------------');

  print(catalogue.any((f) => f.annee == 2019 && f.note == 9.0));

  var newFilms = filmsDisponible.map(
    (f) => "Inception (${f.annee}) -- ${f.note}/10 \n",
  );
  print(newFilms);

  print('------------------------------------------------------------------');

  catalogue.forEach((f) {
    if (f.note > 8) {
      print("${f.titre} : ${f.note}");
    }
  });
}
