import 'dart:convert';
import 'package:apps/ServerUrl.dart';
import 'package:http/http.dart' as http;

import 'AdminModel.dart';

class AdminInfoApiServices {
  final String baseUrl = ServerUrl.baseUrl;

  // 🔹 Add Admin
  Future<void> addAdmin(AdminModel admin) async {
    final url = Uri.parse('$baseUrl/api/AdminInfo/addAdmin');
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(admin.toJson()),
    );

    if (response.statusCode != 201) {
      throw Exception(jsonDecode(response.body)['message'] ?? 'Failed to add admin');
    }
  }

  // 🔹 Get All Admins
  Future<List<AdminModel>> getAllAdmins() async {
    final url = Uri.parse('$baseUrl/api/AdminInfo/getAllAdmins');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => AdminModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load admins');
    }
  }

  // 🔹 Get Admin by UUID
  Future<AdminModel> getAdminByUUID(String uuid) async {
    final url = Uri.parse('$baseUrl/api/AdminInfo/getAdminByUUID/$uuid');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return AdminModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception(jsonDecode(response.body)['message'] ?? 'Admin not found');
    }
  }

  // 🔹 Update Admin by UUID
  Future<void> updateAdminByUUID(String uuid, AdminModel updatedAdmin) async {
    final url = Uri.parse('$baseUrl/api/AdminInfo/updateAdminByUUID/$uuid');
    final response = await http.patch(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(updatedAdmin.toJson()),
    );

    if (response.statusCode != 200) {
      throw Exception(jsonDecode(response.body)['message'] ?? 'Failed to update admin');
    }
  }

  // 🔹 Delete Admin by UUID
  Future<void> deleteAdminByUUID(String uuid) async {
    final url = Uri.parse('$baseUrl/api/AdminInfo/deleteAdminByUUID/$uuid');
    final response = await http.delete(url);

    if (response.statusCode != 200) {
      throw Exception(jsonDecode(response.body)['message'] ?? 'Failed to delete admin');
    }
  }
  
}
