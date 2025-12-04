// import 'dart:convert';

// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';

// class AuthenticationService {
//   static const String baseUrl = "http://192.168.1.5:8000/api";

//   Future<Map<String, dynamic>> signup(
//     String name,
//     String email,
//     String password,
//   ) async {
//     final response = await http.post(
//       Uri.parse('$baseUrl/signup'),
//       headers: {"Content-Type": "application/json"},
//       body: jsonEncode({'name': name, 'email': email, 'password': password}),
//     );

//     return jsonDecode(response.body);
//   }

//   Future<Map<String, dynamic>> login(String email, String password) async {
//     final response = await http.post(
//       Uri.parse('$baseUrl/login'),
//       headers: {"Contenty-Type": "application/json"},
//       body: jsonEncode({"email": email, "password": password}),
//     );
//     final data = jsonDecode(response.body);

//     if (response.statusCode == 200 && data['token'] != null) {
//       final SharedPreferences pref = await SharedPreferences.getInstance();
//       pref.setString('token', data['token']);
//     }
//     return data;
//   }

//   Future<void> _saveToken(String token) async {
//     final SharedPreferences pref = await SharedPreferences.getInstance();
//     pref.setString('token', token);
//   }

//   Future<void> clearToken() async {
//     final SharedPreferences pref = await SharedPreferences.getInstance();
//     pref.remove('token');
//   }

//   Future<String?> getToken() async {
//     final SharedPreferences pref = await SharedPreferences.getInstance();
//     pref.getString('token');
//   }

//   Future<bool> isLoggedIn() async {
//     final token = await getToken();
//     return token != null && token.isNotEmpty;
//   }
// }

import 'dart:convert';
import 'package:eventup/repository/apiservices.dart';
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

    if (response.statusCode >= 200 &&
        response.statusCode < 300 &&
        data.containsKey('token')) {
      await _saveToken(data['token']);
      final prefs = await SharedPreferences.getInstance();
      // await prefs.setString('username', data['data']['name'] ?? '');
      await prefs.setString('name', data['name'] ?? '');
      await prefs.setString('email', data['data'] ?? '');
    }

    return data;
    // final Map<String, dynamic> body = jsonDecode(response.body);

    // if (response.statusCode < 200 || response.statusCode >= 300) {
    //   throw Exception(body['message'] ?? "Login failed");
    // }

    // // Extract token
    // if (!body.containsKey('token')) {
    //   throw Exception("Token missing in response");
    // }

    // await _saveToken(body['token']);

    // // Save user data safely
    // final prefs = await SharedPreferences.getInstance();
    // final user = body['user'] ?? body['data'] ?? {};
    // await prefs.setString('name', user['name']?.toString() ?? '');
    // await prefs.setString('email', user['email']?.toString() ?? '');

    // return body;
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
      await clearToken(); // remove from local storage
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
