import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';

class AuthService {
  // ============================================================
  // ⚠️ CHANGE THIS TO YOUR PHP SERVER IP ADDRESS ⚠️
  // ============================================================
  // Example: 'http://192.168.1.100' (if using bridged network)
  // Example: 'http://10.0.2.15' (VM NAT IP)
  // Example: 'http://localhost:8080' (if using port forwarding)
  static const String PHP_SERVER = 'http://192.168.50.7';
  // ============================================================

  /// Register a new user
  /// Endpoint: POST /auth/register.php
  /// Returns: User object if successful, null if failed
  Future<User?> register({
    required String username,
    required String email,
    required String password,
  }) async {
    try {
      final url = '$PHP_SERVER/auth/register.php';
      print('🚀 ========== REGISTER REQUEST ==========');
      print('📝 URL: $url');
      print('📝 Username: $username');
      print('📝 Email: $email');
      print('📝 Password length: ${password.length}');

      final requestBody = json.encode({
        'username': username,
        'email': email,
        'password': password,
      });
      print('📝 Request body: $requestBody');

      final response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: requestBody,
      );

      print('📡 Response status: ${response.statusCode}');
      print('📡 Response headers: ${response.headers}');
      print('📡 Response body: ${response.body}');
      print('🚀 ========================================');

      if (response.statusCode == 201) {
        final Map<String, dynamic> data = json.decode(response.body);

        if (data['success'] == true && data['user'] != null) {
          print('✅ User registered successfully');
          return User.fromJson(data['user']);
        }
      } else if (response.statusCode == 409) {
        final Map<String, dynamic> data = json.decode(response.body);
        print('⚠️ Registration failed: ${data['message']}');
        throw Exception(data['message']);
      } else if (response.statusCode == 400) {
        final Map<String, dynamic> data = json.decode(response.body);
        print('⚠️ Invalid input: ${data['message']}');
        throw Exception(data['message']);
      }

      print('❌ Registration failed with status: ${response.statusCode}');
      return null;
    } catch (e) {
      print('❌ Error during registration: $e');
      rethrow;
    }
  }

  /// Login user
  /// Endpoint: POST /auth/login.php
  /// Returns: User object if successful, null if failed
  Future<User?> login({
    required String username,
    required String password,
  }) async {
    try {
      final url = '$PHP_SERVER/auth/login.php';
      print('🚀 ========== LOGIN REQUEST ==========');
      print('🔐 URL: $url');
      print('🔐 Username: $username');
      print('🔐 Password length: ${password.length}');

      final requestBody = json.encode({
        'username': username,
        'password': password,
      });
      print('🔐 Request body: $requestBody');

      final response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: requestBody,
      );

      print('📡 Response status: ${response.statusCode}');
      print('📡 Response headers: ${response.headers}');
      print('📡 Response body: ${response.body}');
      print('🚀 ====================================');

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);

        if (data['success'] == true && data['user'] != null) {
          print('✅ Login successful');
          return User.fromJson(data['user']);
        }
      } else if (response.statusCode == 401) {
        final Map<String, dynamic> data = json.decode(response.body);
        print('⚠️ Login failed: ${data['message']}');
        throw Exception(data['message']);
      }

      print('❌ Login failed');
      return null;
    } catch (e) {
      print('❌ Error during login: $e');
      rethrow;
    }
  }

  /// Validate email format
  bool isValidEmail(String email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }

  /// Validate password strength
  bool isValidPassword(String password) {
    return password.length >= 6;
  }
}
