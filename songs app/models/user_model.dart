class UserModel {
  final String name;
  final String age;
  final String email;
  final String password;

  UserModel({
    required this.name,
    required this.age,
    required this.email,
    required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'age': age,
      'email': email,
      'password': password,
    };
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'],
      age: json['age'],
      email: json['email'],
      password: json['password'],
    );
  }
}