class EmergencyRequest {
  final String name;
  final String email;
  final String phone;
  final String subject;
  final String service;

  EmergencyRequest(
      {required this.name,
      required this.email,
      required this.phone,
      required this.subject,
      required this.service});

  EmergencyRequest.fromJson(Map<String, dynamic> json)
      : name = json['name'] as String? ?? "",
        email = json['email'] as String? ?? "",
        phone = json['phone'] as String? ?? "",
        subject = json['subject'] as String? ?? "",
        service = json['service'] as String? ?? "";

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'subject': subject,
      'service': service,
    };
  }
}
