import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../services/user_session.dart';
import '../../source/auth_source.dart';
import '../../providers/library_provider.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final AuthSource _authSource = AuthSource();
  String? _errorMessage;

  bool _isLoading = false;



  Future<void> _handleLogin() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    final username = _usernameController.text.trim();
    final password = _passwordController.text;

    final user = await _authSource.login(username, password);

    if (user != null) {
      await UserSession.save(user);
      await ref.read(savedBooksProvider.notifier).load(); // 🔁 Load đúng userId mới

      if (mounted) {

        Navigator.pushReplacementNamed(context, '/home');
      }
    } else {
      setState(() {
        _errorMessage = 'Sai tài khoản hoặc mật khẩu';
      });
    }
    if (mounted) {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Đăng nhập')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(
              controller: _usernameController,
              decoration: const InputDecoration(labelText: 'Tên đăng nhập'),
            ),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Mật khẩu'),
            ),

            const SizedBox(height: 20),

            _isLoading
                ? const CircularProgressIndicator() // ✅ Hiện khi đang xử lý
                : ElevatedButton(
              onPressed: _handleLogin,
              child: const Text('Đăng nhập'),
            ),

            if (_errorMessage != null) ...[
              const SizedBox(height: 16),
              Text(_errorMessage!, style: const TextStyle(color: Colors.red)),
            ],
            const SizedBox(height: 20),
            const Text("TK: user     ||  MK: 1234"),
            const SizedBox(height: 10),
            const Text("TK: user1     ||  MK: 1234"),
            const SizedBox(height: 10),
            const Text("TK: user2     ||  MK: 1234"),
          ],
        ),
      ),
    );
  }
}
