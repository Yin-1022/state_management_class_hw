import '../models/app_user.dart';

class AuthException implements Exception {
  final String message;
  AuthException(this.message);
}

class AuthService {
  // 假帳號密碼：可自行改
  final _accounts = const <String, Map<String, dynamic>>{
    'cust': {'password': '1234', 'role': UserRole.customer, 'displayName': 'Customer A'},
    'store': {'password': '1234', 'role': UserRole.store, 'displayName': 'Store Owner'},
  };

  Future<AppUser> login(String username, String password) async {
    await Future.delayed(const Duration(milliseconds: 350));
    final raw = _accounts[username];
    if (raw == null) throw AuthException('帳號不存在');
    if (raw['password'] != password) throw AuthException('密碼錯誤');

    return AppUser(
      username: username,
      role: raw['role'] as UserRole,
      displayName: raw['displayName'] as String,
    );
  }

  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 150));
  }
}
