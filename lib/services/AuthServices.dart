import 'dart:convert';
import 'package:click_zone_app/model/UserModel.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/constants.dart';

class AuthService {
  final String loginUrl = '$kBaseUrl/auth/login.php';
  final String registerUrl = '$kBaseUrl/auth/register.php';
  final String updatePasswordUrl = '$kBaseUrl/auth/update_password.php'; // Adjust endpoint as needed
    final String verifyOtpUrl = '$kBaseUrl/auth/verify_otp.php'; // Adjust endpoint as needed
  final String forgotPasswordUrl = '$kBaseUrl/auth/forgot_password.php'; // Adjust endpoint as needed

  final storage = const FlutterSecureStorage();

  /// Log in user and store their data securely
  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse(loginUrl),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'email': email.trim(),
          'password': password.trim(),
        }),
      );

      final Map<String, dynamic> responseData = json.decode(response.body);

      if (response.statusCode == 200 && responseData['status'] == true) {
        final userJson = responseData['data'];
        final user = UserModel.fromJson(userJson);
       
        // Save token securely
        await storage.write(key: 'token', value: user.token);

        // Save full user info in SharedPreferences
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('user', json.encode(user.toJson()));
    
        return {'status': true, 'message': responseData['message']};
      } else {
        return {
          'status': false,
          'message': responseData['message'] ?? 'Login failed',
        };
      }
    } catch (e) {
      return {
        'status': false,
        'message': 'Error occurred: $e',
      };
    }
  }

  /// Register a new user
  Future<Map<String, dynamic>> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String phoneNumber,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(registerUrl),
        headers: {'Content-Type': 'application/json'},
  
        body: json.encode({
          'first_name': firstName.trim(),
          'last_name': lastName.trim(),
          'email': email.trim(),
          'password': password.trim(),
          'phonenumber': phoneNumber.trim(),
        }),
      );

      final Map<String, dynamic> responseData = json.decode(response.body);

      if (response.statusCode == 200 && responseData['status'] == true) {
        return {'status': true, 'message': responseData['message'], 'data': responseData['data']};
      } else {
        print('register response: $responseData');
        return {
          'status': false,
          'message': responseData['message'] ?? 'Registration failed',
        };
      }
    } catch (e) {
      return {
        'status': false,
        'message': 'Error occurred: $e',
      };
    }
  }

  /// Send OTP to user's email for verification or password reset
  Future<Map<String, dynamic>> forgotPasword({required String email}) async {
    try {
      final response = await http.post(
        Uri.parse(forgotPasswordUrl),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'email': email.trim()}),
      );

      final Map<String, dynamic> responseData = json.decode(response.body);

      if (response.statusCode == 200 && responseData['status'] == true) {
        return {'status': true, 'message': responseData['message']};
      } else {
        return {
          'status': false,
          'message': responseData['message'] ?? 'Failed to send OTP',
        };
      }
    } catch (e) {
      return {
        'status': false,
        'message': 'Error occurred: $e',
      };
    }
  }

  /// Verify OTP for email verification or password reset
  Future<Map<String, dynamic>> verifyOtp({
    required String email,
    required String otp,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(verifyOtpUrl),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'email': email.trim(),
          'otp': otp.trim(),
        }),
      );

      final Map<String, dynamic> responseData = json.decode(response.body);

      if (response.statusCode == 200 && responseData['status'] == true) {
        return {'status': true, 'message': responseData['message']};
      } else {
        return {
          'status': false,
          'message': responseData['message'] ?? 'OTP verification failed',
        };
      }
    } catch (e) {
      return {
        'status': false,
        'message': 'Error occurred: $e',
      };
    }
  }

  /// Update user password
  Future<Map<String, dynamic>> updatePassword({
    required String email,
    required String newPassword,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(updatePasswordUrl),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'email': email.trim(),
          'new_password': newPassword.trim(),
        }),
      );

      final Map<String, dynamic> responseData = json.decode(response.body);

      if (response.statusCode == 200 && responseData['status'] == true) {
        return {'status': true, 'message': responseData['message']};
      } else {
        return {
          'status': false,
          'message': responseData['message'] ?? 'Password update failed',
        };
      }
    } catch (e) {
      return {
        'status': false,
        'message': 'Error occurred: $e',
      };
    }
  }

  /// Get token securely
  Future<String?> getToken() async {
    return await storage.read(key: 'token');
  }

  /// Check if user is logged in (based on token)
  Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }

  /// Log out user
  Future<void> logout() async {
    await storage.delete(key: 'token');
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('user');
  }

  /// Get full user model from local storage
  Future<UserModel?> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userString = prefs.getString('user');

    if (userString != null) {
      final Map<String, dynamic> userMap = json.decode(userString);
      return UserModel.fromJson(userMap);
    }
    return null;
  }
}
