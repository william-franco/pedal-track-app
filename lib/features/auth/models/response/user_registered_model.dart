class UserRegisteredModel {
  final int? id;
  final String? name;
  final String? email;

  UserRegisteredModel({this.id, this.name, this.email});

  UserRegisteredModel copyWith({int? id, String? name, String? email}) =>
      UserRegisteredModel(
        id: id ?? this.id,
        name: name ?? this.name,
        email: email ?? this.email,
      );

  factory UserRegisteredModel.fromJson(Map<String, dynamic> json) =>
      UserRegisteredModel(
        id: json['id'],
        name: json['name'],
        email: json['email'],
      );

  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'email': email};
}
