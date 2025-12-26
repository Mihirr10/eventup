import 'dart:convert';
import 'package:eventup/services/apiservices.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthenticationService {
  static String baseUrl = Apiservices.baseURL;

  static const String loginEndpoint = "/login";
  static const String logoutEndpoint = "/logout";
  static const String profileEndpoint = "/profile";

  Future<void> _saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token);
  }

  Future<void> clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }

  Future<Map<String, dynamic>> login(String email, String password) async {
    final url = Uri.parse(Apiservices.login);

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
        "Accept": "application/json",
      },
      body: jsonEncode({"email": email, "password": password}),
    );

    final Map<String, dynamic> data = jsonDecode(response.body);

    if (response.statusCode >= 400 || data['status'] == false) {
      throw Exception(data['message'] ?? "Login failed");
    }

    if ((data.containsKey('token') || response.statusCode == 200) ||
        data['status'] == true) {
      await _saveToken(data['token']);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('name', data['name'] ?? '');
      await prefs.setString('email', data['email'] ?? '');
    }

    return data;
  }

  Future<bool> logout() async {
    final token = await getToken();
    if (token == null) {
      return false;
    }

    final url = Uri.parse(Apiservices.logout);
    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
        "Accept": "application/json",
        "Authorization": "Bearer $token",
      },
    );

    if (response.statusCode == 401) {
      return false;
    }

    if (response.statusCode == 200) {
      await clearToken();
      return true;
    }

    return false;
  }

  Future<Map<String, dynamic>> getProfile() async {
    final token = await getToken();
    if (token == null) {
      throw Exception('No token found');
    }

    final url = Uri.parse(baseUrl + profileEndpoint);
    final response = await http.get(
      url,
      headers: {
        "Content-Type": "application/json",
        "Accept": "application/json",
        "Authorization": "Bearer $token",
      },
    );

    return jsonDecode(response.body);
  }
}
