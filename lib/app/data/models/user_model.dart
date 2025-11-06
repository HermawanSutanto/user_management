import 'dart:convert';

User userFromJson(String str) => User.fromJson(json.decode(str));
String userToJson(User data) => json.encode(data.toJson());

class User {
  // 1. Ubah 'id' menjadi final dan biarkan String (kita konversi)
  final String id;
  final String name;
  final String email;

  // 2. Izinkan avatarUrl menjadi null
  final String? avatarUrl;

  final DateTime createdAt;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.avatarUrl, // <-- Tidak lagi 'required'
    required this.createdAt,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    // 3. Konversi 'id' (int) menjadi String
    id: json["id"].toString(),

    name: json["name"],
    email: json["email"],

    // 4. 'avatar_url' sekarang aman jika isinya null
    avatarUrl: json["avatar_url"],

    createdAt: DateTime.parse(json["created_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "email": email,
    "avatar_url": avatarUrl,
    "created_at": createdAt.toIso8601String(),
  };
}
