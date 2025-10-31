class UserModel {
  final String id;
  final String username;
  final String email;

  UserModel({required this.email, required this.username, required this.id});


  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      email: map["email"],
      username: map["username"],
      id: map["id"],
    );
  }

  Map<String, dynamic> toMap() {
    return {"email": email, "username": username, "id": id};
  }
}
