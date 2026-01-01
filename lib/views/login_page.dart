import 'package:flutter/material.dart';
import '../models/app_user.dart';
import '../services/auth_service.dart';
import 'customer/customer_home_page.dart';
import 'store/store_home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _authService = AuthService();
  final _userCtrl = TextEditingController(text: 'cust');
  final _passCtrl = TextEditingController(text: '1234');

  bool _isLoading = false;
  String? _error;

  Future<void> _login() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final user = await _authService.login(_userCtrl.text.trim(), _passCtrl.text);
      if (!mounted) return;

      // TODO(HW): 這裡應該改成「設定登入狀態」(Provider/BLoC)
      if (user.role == UserRole.customer) {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => CustomerHomePage(user: user)));
      } else {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => StoreHomePage(user: user)));
      }
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text('假帳號：cust / 1234（顧客） | store / 1234（店家）'),
            const SizedBox(height: 12),
            TextField(
              controller: _userCtrl,
              decoration: const InputDecoration(labelText: 'Username'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _passCtrl,
              decoration: const InputDecoration(labelText: 'Password'),
              obscureText: true,
            ),
            const SizedBox(height: 12),
            if (_error != null) Text(_error!, style: const TextStyle(color: Colors.red)),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: _isLoading ? null : _login,
              child: _isLoading ? const Text('Loading...') : const Text('Login'),
            ),
          ],
        ),
      ),
    );
  }
}
