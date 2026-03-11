class Redacteur {
  String id;
  String nom;
  String specialite;

  Redacteur({
    required this.id,
    required this.nom,
    required this.specialite,
  });

  Map<String, dynamic> toMap() {
    return {
      'nom': nom,
      'specialite': specialite,
    };
  }

  factory Redacteur.fromMap(String id, Map<String, dynamic> map) {
    return Redacteur(
      id: id,
      nom: map['nom'],
      specialite: map['specialite'],
    );
  }
}