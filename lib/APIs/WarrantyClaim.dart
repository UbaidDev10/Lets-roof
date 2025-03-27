class WarrantyClaim {
  final String name;
  final String email;
  final String phone;
  final String comments;

  WarrantyClaim(
      {required this.name,
      required this.email,
      required this.phone,
      required this.comments});

  WarrantyClaim.fromJson(Map<String, dynamic> json)
      : name = json['name'] as String? ?? "",
        email = json['email'] as String? ?? "",
        phone = json['phone'] as String? ?? "",
        comments = json['comments'] as String? ?? "";

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'comments': comments,
    };
  }
}
