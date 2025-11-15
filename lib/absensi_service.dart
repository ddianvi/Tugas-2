import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart'; // for kDebugMode

class AbsensiResponse {
  final String title;
  final String message;

  AbsensiResponse({required this.title, required this.message});
}

class AbsensiService {
  static const String apiUrl =
      "https://absensi-mobile.primakarauniversity.ac.id/api/absensi";

  static Future<AbsensiResponse> kirimData({
    required String nama,
    required String nim,
    required String kelas,
    required String jenisKelamin,
    required String device,
  }) async {
    final Map<String, dynamic> bodyMap = {
      "nama": nama,
      "nim": nim,
      "kelas": kelas,
      "jenis_kelamin": jenisKelamin,
      "device": device,
    };

    final String bodyJson = jsonEncode(bodyMap);

    try {
      // Cetak request (hanya di debug mode)
      if (kDebugMode) {
        debugPrint('==> POST $apiUrl');
        // pretty print JSON
        const encoder = JsonEncoder.withIndent('  ');
        debugPrint('Request body:\n${encoder.convert(bodyMap)}');
      }

      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {"Content-Type": "application/json"},
        body: bodyJson,
      );

      if (kDebugMode) {
        debugPrint('HTTP status: ${response.statusCode}');
        // try parse response body dan pretty print
        try {
          final parsed = jsonDecode(response.body);
          const encoder = JsonEncoder.withIndent('  ');
          debugPrint('Response body:\n${encoder.convert(parsed)}');
        } catch (e) {
          debugPrint('Response body (raw): ${response.body}');
        }
      }

      final data = jsonDecode(response.body);

      if (data["status"] == "success") {
        return AbsensiResponse(
          title: "Berhasil",
          message: data["message"] ?? "Absensi berhasil",
        );
      } else {
        String error = "";
        if (data["message"] is Map) {
          error = data["message"].values.first[0].toString();
        } else {
          error = data["message"].toString();
        }
        return AbsensiResponse(
          title: "Gagal",
          message: error,
        );
      }
    } catch (e) {
      if (kDebugMode) debugPrint('Exception saat kirim: $e');
      return AbsensiResponse(title: "Gagal", message: "Terjadi error: $e");
    }
  }
}
