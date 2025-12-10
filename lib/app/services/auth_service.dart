import 'package:get_storage/get_storage.dart';

class AuthService {
  final _box = GetStorage();
  final _tokenKey = 'token';

  // simpan token
  void saveToken(String token) {
    _box.write(_tokenKey, token);
  }

  // ambil token
  String? getToken() {
    return _box.read(_tokenKey);
  }

  // cek login
  bool isLoggedIn() {
    return getToken() != null;
  }

  // logout
  void logout() {
    _box.remove(_tokenKey);
  }
}
