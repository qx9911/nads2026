import 'dart:html';

class AuthStore {
  static const _tokenKey = 'jwt_token';

  static void saveToken(String token) {
    window.localStorage[_tokenKey] = token;
  }

  static String? get token => window.localStorage[_tokenKey];

  static bool get isLoggedIn => token != null;

  static Future<void> logout() async {
    window.localStorage.remove(_tokenKey);
  }
}
