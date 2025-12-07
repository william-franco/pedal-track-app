class RegisterAuthModel {
  final String? name;
  final String? email;
  final String? password;

  RegisterAuthModel({this.name, this.email, this.password});

  RegisterAuthModel copyWith({String? name, String? email, String? password}) =>
      RegisterAuthModel(
        name: name ?? this.name,
        email: email ?? this.email,
        password: password ?? this.password,
      );

  factory RegisterAuthModel.fromJson(Map<String, dynamic> json) =>
      RegisterAuthModel(
        name: json['name'],
        email: json['email'],
        password: json['password'],
      );

  Map<String, dynamic> toJson() => {
    'name': name,
    'email': email,
    'password': password,
  };
}
