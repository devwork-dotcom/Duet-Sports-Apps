import 'dart:convert';
import 'package:apps/ServerUrl.dart';
import 'package:http/http.dart' as http;

import 'UserModel.dart';

class UserInfoApiServices {
  final String baseUrl = ServerUrl.baseUrl;

  // 🔹 Add User
  Future<void> addUser(UserModel user) async {
    final url = Uri.parse('$baseUrl/api/UserInfo/addUser');
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(user.toJson()),
    );

    if (response.statusCode != 201) {
      throw Exception(jsonDecode(response.body)['message'] ?? 'Failed to add user');
    }
  }

  // 🔹 Get All Users
  Future<List<UserModel>> getAllUsers() async {
    final url = Uri.parse('$baseUrl/api/UserInfo/getAllUsers');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => UserModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load users');
    }
  }

  // 🔹 Get User by UUID
  Future<UserModel> getUserByUUID(String uuid) async {
    final url = Uri.parse('$baseUrl/api/UserInfo/getUserByUUID/$uuid');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return UserModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception(jsonDecode(response.body)['message'] ?? 'User not found');
    }
  }

  // 🔹 Update User by UUID
  Future<void> updateUserByUUID(String uuid, UserModel updatedUser) async {
    final url = Uri.parse('$baseUrl/api/UserInfo/updateUserByUUID/$uuid');
    final response = await http.patch(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(updatedUser.toJson()),
    );

    if (response.statusCode != 200) {
      throw Exception(jsonDecode(response.body)['message'] ?? 'Failed to update user');
    }
  }

  // 🔹 Delete User by UUID
  Future<void> deleteUserByUUID(String uuid) async {
    final url = Uri.parse('$baseUrl/api/UserInfo/deleteUserByUUID/$uuid');
    final response = await http.delete(url);

    if (response.statusCode != 200) {
      throw Exception(jsonDecode(response.body)['message'] ?? 'Failed to delete user');
    }
  }
}
