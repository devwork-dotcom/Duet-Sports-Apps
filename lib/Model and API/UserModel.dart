class UserModel {
  final String uuid;
  final String name;
  final String phone;
  final String department;

  UserModel({
    required this.uuid,
    required this.name,
    required this.phone,
    required this.department,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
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
