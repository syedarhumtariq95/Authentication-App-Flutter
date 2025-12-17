class AppUser {
  final String uid;
  final String email;
  final String name;
  final int age;
  final String gender;

  AppUser({
    required this.uid,
    required this.email,
    required this.name,
    required this.age,
    required this.gender,
  });

  Map<String, dynamic> toMap() {
    return {
      "uid": uid,
      "email": email,
      "name": name,
      "age": age,
      "gender": gender,
    };
  }

  factory AppUser.fromMap(Map<String, dynamic> map) {
    return AppUser(
      uid: map["uid"],
      email: map["email"],
      name: map["name"],
      age: map["age"],
      gender: map["gender"],
    );
  }
}
