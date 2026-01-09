import 'dart:convert';
import 'package:http/http.dart' as http;
import 'auth_service.dart';

class UserService {
  static const base = "http://localhost:20010/api/users";

  static Map<String, String> _headers() => {
        "Content-Type": "application/json",
        "Authorization": "Bearer ${AuthService.getToken()}",
      };

  static Future<Map<String, dynamic>> list({
    String keyword = "",
    int page = 1,
    int pageSize = 10,
  }) async {
    final uri = Uri.parse(base).replace(queryParameters: {
      "keyword": keyword,
      "page": page.toString(),
      "page_size": pageSize.toString(),
    });

    final res = await http.get(uri, headers: _headers());
    final data = jsonDecode(res.body);

    // 兼容兩種回傳格式
    if (data is List) {
      // backend 尚未分頁 → 前端處理
      final start = (page - 1) * pageSize;
      final end = start + pageSize;
      final items = data.skip(start).take(pageSize).toList();
      return {
        "items": items,
        "total": data.length,
      };
    }

    return {
      "items": data["items"],
      "total": data["total"],
    };
  }
}
