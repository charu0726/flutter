class User {
  int? userId;
  String username;
  String email;
  String password;

  User({
    this.userId,
    required this.username,
    required this.email,
    required this.password,
  });

  Map<String, dynamic> toMap() {
    return {
      'user_id': userId,
      'username': username,
      'email': email,
      'password': password,
    };
  }
}
