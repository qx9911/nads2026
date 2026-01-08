import 'dart:convert';
import 'dart:html' as html;
import 'package:http/http.dart' as http;

class AuthService {
  static String? token;

  static String get base {
    final host = html.window.location.hostname;
    return 'http://$host:20010';
  }

  /// 初始化：從 localStorage 載入 token
  static void init() {
    token = html.window.localStorage['jwt'];
  }

  static Future<bool> login(String username, String password) async {
    try {
      final res = await http.post(
        Uri.parse('$base/api/auth/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'username': username,
          'password': password,
        }),
      );

      if (res.statusCode != 200) return false;

      final data = jsonDecode(res.body);
      token = data['access_token'];

      if (token != null) {
        html.window.localStorage['jwt'] = token!;
      }

      return true;
    } catch (_) {
      return false;
    }
  }

  static Future<bool> check() async {
    if (token == null) return false;

    try {
      final res = await http.get(
        Uri.parse('$base/api/auth/me'),
        headers: {'Authorization': 'Bearer $token'},
      );

      return res.statusCode == 200;
    } catch (_) {
      return false;
    }
  }

  static Future<List<dynamic>> users() async {
    final res = await http.get(
      Uri.parse('$base/api/users'),
      headers: {'Authorization': 'Bearer $token'},
    );

    return jsonDecode(res.body);
  }

  static void logout() {
    token = null;
    html.window.localStorage.remove('jwt');
  }
}
