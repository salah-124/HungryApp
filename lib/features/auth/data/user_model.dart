class UserModel {
  final String name;
  final String email;
  final String? image;
  final String? token;
  final String? visa;
  final String? address;
  final int? id;

  UserModel({
    required this.name,
    required this.email,
    this.token,
    this.image,
    this.visa,
    this.address,
    this.id,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'] ?? "",
      email: json['email'] ?? "",
      image: json['avatar'] ?? "",
      token: json['access_token'] ?? "",
      address: json['updatedAt'] ?? '',
      id: json['id'] ?? '',
    );
  }
}
