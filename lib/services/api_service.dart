// lib/services/api_service.dart

import 'dart:convert';
import 'package:http/http.dart' as http;
import '../screens/models/user_model.dart';

class ApiService {
  static const String _baseUrl = 'https://reqres.in/api';
  static const String _apiKey = 'reqres_e441255e54dd4b82abcfc1ea771fdc78';

  // Header standar: tipe konten JSON + API Key untuk autentikasi
  static Map<String, String> get _headers => {
        'Content-Type': 'application/json',
        'x-api-key': _apiKey,
      };

  // ─── GET: Ambil daftar pengguna ───────────────────────────────────────────
  static Future<List<UserModel>> getUsers({int page = 2}) async {
    final url = Uri.parse('$_baseUrl/users?page=$page');
    final response = await http.get(url, headers: _headers);

    if (response.statusCode == 200) {
      final Map<String, dynamic> body = jsonDecode(response.body);
      final List<dynamic> dataList = body['data'];

      return dataList.map((item) => UserModel.fromJson(item)).toList();
    } else {
      throw Exception('Gagal memuat data. Status: ${response.statusCode}');
    }
  }

  // ─── POST: Login Manual ───────────────────────────────────────────────────
  static Future<String> login(String email, String password) async {
    final url = Uri.parse('$_baseUrl/login');
    final response = await http.post(
      url,
      headers: _headers,
      body: jsonEncode({'email': email, 'password': password}),
    );

    final Map<String, dynamic> body = jsonDecode(response.body);

    if (response.statusCode == 200) {
      return body['token'] as String;
    } else {
      throw Exception(body['error'] ?? 'Login gagal');
    }
  }

  // ─── POST: Register Manual ────────────────────────────────────────────────
  static Future<Map<String, dynamic>> register(
    String email,
    String password,
  ) async {
    final url = Uri.parse('$_baseUrl/register');
    final response = await http.post(
      url,
      headers: _headers,
      body: jsonEncode({'email': email, 'password': password}),
    );

    final Map<String, dynamic> body = jsonDecode(response.body);

    if (response.statusCode == 200) {
      return {'id': body['id'], 'token': body['token']};
    } else {
      throw Exception(body['error'] ?? 'Registrasi gagal');
    }
  }

  // ─── POST: Lupa Kata Sandi (Simulasi) ─────────────────────────────────────
  static Future<void> forgotPassword(String email) async {
    try {
      // Simulasi delay jaringan (seolah-olah sedang menghubungi server)
      await Future.delayed(const Duration(seconds: 2));

      // Simulasi backend sungguhan nantinya akan seperti ini:
      /*
      final url = Uri.parse('$_baseUrl/forgot-password');
      final response = await http.post(
        url,
        headers: _headers,
        body: jsonEncode({'email': email}),
      );
      
      if (response.statusCode != 200) {
        final body = jsonDecode(response.body);
        throw Exception(body['error'] ?? 'Gagal mengirim email reset');
      }
      */

      // Menganggap sukses untuk keperluan UI:
      return;
    } catch (e) {
      throw Exception('Terjadi kesalahan: $e');
    }
  }
}