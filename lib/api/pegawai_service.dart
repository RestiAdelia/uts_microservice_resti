import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:appberitaa_flutter/model/model_pegawai.dart';

class PegawaiService {
  static const String _baseUrl = "http://192.168.18.176:8085/pegawai/getPegawai.php";

  // 🔹 GET ALL PEGAWAI
  static Future<ModelPegawai?> getPegawaiList() async {
    try {
      final response = await http.get(Uri.parse(_baseUrl));
      if (response.statusCode == 200) {
        return modelPegawaiFromJson(response.body);
      } else {
        throw Exception("Gagal memuat data pegawai (${response.statusCode})");
      }
    } catch (e) {
      print("Error getPegawaiList: $e");
      return null;
    }
  }

  // 🔹 GET DETAIL PEGAWAI
  static Future<Datum?> getPegawaiDetail(int id) async {
    try {
      final response = await http.get(Uri.parse("$_baseUrl?id=$id"));
      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        if (jsonData["isSuccess"] == true) {
          final data = jsonData["data"];
          if (data != null) {
            return Datum.fromJson(data);
          }
        }
      }
      return null;
    } catch (e) {
      print("Error getPegawaiDetail: $e");
      return null;
    }
  }

  // 🔹 ADD PEGAWAI (POST)
  static Future<bool> addPegawai(Datum data) async {
    try {
      final response = await http.post(
        Uri.parse(_baseUrl),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "name": data.name,
          "position": data.position,
          "phone": data.phone,
          "email": data.email,
          "address": data.address,
        }),
      );

      final result = jsonDecode(response.body);
      return result["isSuccess"] == true;
    } catch (e) {
      print("Error addPegawai: $e");
      return false;
    }
  }

  // 🔹 UPDATE PEGAWAI (PUT)
  static Future<bool> updatePegawai(Datum data) async {
    try {
      final response = await http.put(
        Uri.parse(_baseUrl),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "id": data.id,
          "name": data.name,
          "position": data.position,
          "phone": data.phone,
          "email": data.email,
          "address": data.address,
        }),
      );

      final result = jsonDecode(response.body);
      return result["isSuccess"] == true;
    } catch (e) {
      print("Error updatePegawai: $e");
      return false;
    }
  }

  // 🔹 DELETE PEGAWAI (DELETE)
  static Future<bool> deletePegawai(int id) async {
    try {
      final response = await http.delete(
        Uri.parse(_baseUrl),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"id": id}),
      );

      final result = jsonDecode(response.body);
      return result["isSuccess"] == true;
    } catch (e) {
      print("Error deletePegawai: $e");
      return false;
    }
  }
}
