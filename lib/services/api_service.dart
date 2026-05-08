import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static const String baseUrl = "http://localhost:8080";

  static Future<Map<String, String>> _headers() async {
    final prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");

    return {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token"
    };
  }

  static Future<bool> sendOtp(String phone) async {
    final res = await http.post(
      Uri.parse("$baseUrl/auth/send-otp?phone=$phone"),
    );
    return res.statusCode == 200;
  }

  static Future<Map<String, dynamic>?> verifyOtp(String phone, String otp) async {
    final res = await http.post(
      Uri.parse("$baseUrl/auth/verify-otp?phone=$phone&otp=$otp"),
    );

    if (res.statusCode == 200) {
      return jsonDecode(res.body);
    }
    return null;
  }

  static Future<Map<String, dynamic>?> getProfile() async {
    final res = await http.get(
      Uri.parse("$baseUrl/user/profile"),
      headers: await _headers(),
    );

    if (res.statusCode == 200) {
      return jsonDecode(res.body);
    }
    return null;
  }

  static Future<List<dynamic>> getEmergencyFeed() async {
    final res = await http.get(
      Uri.parse("$baseUrl/emergency/feed"),
      headers: await _headers(),
    );

    if (res.statusCode == 200) {
      return jsonDecode(res.body);
    }
    return [];
  }

  static Future<Map<String, dynamic>?> getEmergencyById(String id) async {
  final res = await http.get(
    Uri.parse("$baseUrl/emergency/$id"),
    headers: await _headers(),
  );

  if (res.statusCode == 200) {
    return jsonDecode(res.body);
  }
  return null;
  }
}