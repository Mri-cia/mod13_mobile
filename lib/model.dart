class User {
  final String name;
  final String description;

  User({required this.name, required this.description});

  Map<String, dynamic> toMap() {
    return {'name': name, 'description': description};
  }
}
