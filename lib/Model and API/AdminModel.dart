class AdminModel {
  final String uuid;
  final String name;
  final String phone;
  final String department;

  AdminModel({
    required this.uuid,
    required this.name,
    required this.phone,
    required this.department,
  });

  factory AdminModel.fromJson(Map<String, dynamic> json) {
    return AdminModel(
      uuid: json['uuid'] ?? '',
      name: json['name'] ?? '',
      phone: json['phone'] ?? '',
      department: json['department'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uuid': uuid,
      'name': name,
      'phone': phone,
      'department': department,
    };
  }
}
