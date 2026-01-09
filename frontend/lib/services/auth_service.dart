import 'dart:convert';
import 'package:http/http.dart' as http;
import 'auth_service.dart';

class AuditService {
  static const String baseUrl = "http://localhost:20010/api/audit";

  static Future<List<dynamic>> list() async {
    final token = AuthService.getToken();
    final res = await http.get(
      Uri.parse(baseUrl),
      headers: {
        "Authorization": "Bearer $token",
      },
    );

    if (res.statusCode != 200) {
      throw Exception("Failed to load audit logs");
    }

    return jsonDecode(res.body);
  }
}
