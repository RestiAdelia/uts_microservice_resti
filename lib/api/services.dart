import 'dart:convert';
import 'dart:async';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'http://192.168.18.176:8085/pegawai';

  // 🔹 LOGIN
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final url = Uri.parse('$baseUrl/login.php');

    try {
      final response = await http
          .post(url, body: {'email': email, 'password': password})
          .timeout(const Duration(seconds: 10));

      print("Login Response body: ${response.body}");

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        return {
          'isSuccess': false,
          'message': 'Gagal koneksi ke server (${response.statusCode})'
        };
      }
    } on TimeoutException {
      return {
        'isSuccess': false,
        'message': 'Waktu koneksi habis, silakan cob a lagi'
      };
    } catch (e) {
      return {
        'isSuccess': false,
        'message': 'Terjadi kesalahan koneksi: $e',
      };
    }
  }

  // 🔹 REGISTER
  Future<Map<String, dynamic>> register({
    required String username,
    required String email,
    required String namaLengkap,
    required String password,
  }) async {
    final url = Uri.parse('$baseUrl/register.php');

    try {
      final response = await http
          .post(url, body: {
            'username': username,
            'email': email,
            'nama_lengkap': namaLengkap,
            'password': password,
          })
          .timeout(const Duration(seconds: 10));

      print("Register Response body: ${response.body}");

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        return {
          'isSuccess': false,
          'message': 'Gagal koneksi ke server (${response.statusCode})'
        };
      }
    } on TimeoutException {
      return {
        'isSuccess': false,
        'message': 'Waktu koneksi habis, silakan coba lagi'
      };
    } catch (e) {
      return {
        'isSuccess': false,
        'message': 'Terjadi kesalahan koneksi: $e',
      };
    }
  }
}
