class Redacteur {
  late final int? id;
  late final String nom;
  late final String email;

  Redacteur({this.id, required this.nom, required this.email});

  Redacteur.fromMap(Map<String, dynamic> map) {
    id = map['id'];
    nom = map['nom'];
    email = map['email'];
  }

  Map<String, Object> toMap() {
    return {'id': id ?? 0, 'nom': nom, 'email': email};
  }
}
