import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class DatabaseHelper {
  // ⚠️ PENTING: Ganti URL ini sesuai konfigurasi kamu
  static String get _baseUrl {
    if (kIsWeb) {
      return "http://localhost/php_api";
    }
    if (defaultTargetPlatform == TargetPlatform.android) {
      return "http://10.0.2.2/php_api";
    }
    return "http://localhost/php_api";
  }

  // --- USER METHODS ---
  Future<int> registerUser(String email, String name, String password) async {
    try {
      final response = await http.post(
        Uri.parse("$_baseUrl/register.php"),
        body: {
          'email': email,
          'password': password,
          'name': name,
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['status'] == 'success') {
          return 1; // Success
        }
      }
      return -1; // Failed
    } catch (e) {
      debugPrint("Error Register: $e");
      return -1;
    }
  }

  Future<Map<String, dynamic>?> loginUser(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse("$_baseUrl/login.php"),
        body: {
          'email': email,
          'password': password,
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['status'] == 'success') {
          // Simpan data user ke SharedPreferences
          final prefs = await SharedPreferences.getInstance();
          final userData = data['data'];
          await prefs.setString('user_id', userData['id'].toString());
          await prefs.setString('user_name', userData['name'] ?? '');
          await prefs.setString('user_email', userData['email'] ?? '');
          await prefs.setString('user_data', jsonEncode(userData));
          
          return userData;
        }
      }
      return null;
    } catch (e) {
      debugPrint("Error Login: $e");
      return null;
    }
  }

  // --- GET CURRENT USER DATA ---
  Future<Map<String, dynamic>?> getCurrentUser() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userData = prefs.getString('user_data');
      if (userData != null) {
        return jsonDecode(userData) as Map<String, dynamic>;
      }
      return null;
    } catch (e) {
      debugPrint("Error Get Current User: $e");
      return null;
    }
  }

  // --- UPDATE USER PROFILE ---
  Future<bool> updateUserProfile(String name, String email) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString('user_id');
      
      if (userId == null) return false;

      // Simpan ke SharedPreferences
      await prefs.setString('user_name', name);
      await prefs.setString('user_email', email);

      // Update di database juga (opsional)
      final response = await http.post(
        Uri.parse("$_baseUrl/update_profile.php"),
        body: {
          'id': userId,
          'name': name,
          'email': email,
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['status'] == 'success') {
          // Update stored user data
          final userData = await getCurrentUser();
          if (userData != null) {
            userData['name'] = name;
            userData['email'] = email;
            await prefs.setString('user_data', jsonEncode(userData));
          }
          return true;
        }
      }
      return true; // Success di local meskipun DB gagal
    } catch (e) {
      debugPrint("Error Update Profile: $e");
      return false;
    }
  }

  // --- CHANGE PASSWORD ---
  Future<bool> changePassword(String email, String oldPassword, String newPassword) async {
    try {
      final response = await http.post(
        Uri.parse("$_baseUrl/change_password.php"),
        body: {
          'email': email,
          'old_password': oldPassword,
          'new_password': newPassword,
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['status'] == 'success';
      }
      return false;
    } catch (e) {
      debugPrint("Error Change Password: $e");
      return false;
    }
  }

  // --- LOGOUT ---
  Future<void> logout() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('user_id');
      await prefs.remove('user_name');
      await prefs.remove('user_email');
      await prefs.remove('user_data');
      await prefs.remove('notifications_enabled');
    } catch (e) {
      debugPrint("Error Logout: $e");
    }
  }

  // --- PRODUCT METHODS ---
  Future<List<Map<String, dynamic>>> getProducts() async {
    try {
      final response = await http.get(Uri.parse("$_baseUrl/get_products.php"));

      if (response.statusCode == 200) {
        List<dynamic> data = jsonDecode(response.body);
        return data.map((e) => e as Map<String, dynamic>).toList();
      }
      return [];
    } catch (e) {
      debugPrint("Error Get Products: $e");
      return [];
    }
  }

  // Note: Add Product implementation can be added similarly if needed.
  // For now, we focus on reading and updating stock as per previous flow.

  Future<int> updateProduct(Map<String, dynamic> product) async {
    try {
      final response = await http.post(
        Uri.parse("$_baseUrl/update_stock.php"),
        body: {
          'id': product['id'].toString(),
          'stockIn': product['stockIn'].toString(),
          'stockRemaining': product['stockRemaining'].toString(),
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['status'] == 'success') {
          return 1;
        }
      }
      return 0;
    } catch (e) {
      debugPrint("Error Update Stock: $e");
      return 0;
    }
  }
}
