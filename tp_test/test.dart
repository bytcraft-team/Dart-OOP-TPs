void main() {
  List<Map<String, dynamic>> etudiants = [
    {
      'nom': 'Ahmed',
      'age': 23,
      'notes': [17, 15, 14, 13],
    },
    {
      'nom': 'Yahia',
      'age': 21,
      'notes': [19, 18, 15, 17],
    },
    {
      'nom': 'Yasmine',
      'age': 22,
      'notes': [8, 10, 9, 7],
    },
  ];

  var etudiantsAvecMoyenne = etudiants.map((e) {
    List<int> notes = e['notes'];
    double moyenne = notes.reduce((a, b) => a + b) / notes.length;
    e['moyenne'] = moyenne;
    return e;
  }).toList();

  var topEtudiants = etudiantsAvecMoyenne.where((e) => e['moyenne'] >= 14);
  topEtudiants.forEach((e) => print("${e['nom']} : ${e['moyenne']}"));

  var meilleurEtudiant = etudiantsAvecMoyenne.reduce(
    (a, b) => a['moyenne'] > b['moyenne'] ? a : b,
  );
  print(
    "meilleur etudiant ${meilleurEtudiant['nom']} : ${meilleurEtudiant['moyenne']}",
  );
}
