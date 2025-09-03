import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../services/user_session.dart';
import '../../providers/library_provider.dart';

class UserPage extends ConsumerStatefulWidget {
  const UserPage({super.key});

  @override
  ConsumerState<UserPage> createState() => _UserPageState();
}

class _UserPageState extends ConsumerState<UserPage> {
  String? _username;
  String? _avatarUrl;
  String? _createdAt;

  bool _isLoggedIn = false;


  @override
  void initState() {
    super.initState();
    _loadUserInfo();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tài khoản của bạn'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: _isLoggedIn
                ? PopupMenuButton<String>(
              tooltip: 'Tùy chọn tài khoản',
              icon: CircleAvatar(
                backgroundImage: _avatarUrl?.isNotEmpty == true
                    ? NetworkImage(_avatarUrl!)
                    : const AssetImage('assets/images/default_avatar.png') as ImageProvider,
                radius: 16,
                backgroundColor: Colors.grey[200],
              ),
              onSelected: (value) {
                if (value == 'logout') {
                  _logout();
                } else if (value == 'settings') {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Tính năng đang phát triển')),
                  );
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem(
                  enabled: false,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _username ?? '',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      if (_createdAt != null)
                        Text(
                          'Tham gia: ${_createdAt!.substring(0, 10)}',
                          style: const TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                    ],
                  ),
                ),
                const PopupMenuDivider(),
                const PopupMenuItem(
                  value: 'settings',
                  child: ListTile(
                    leading: Icon(Icons.settings),
                    title: Text('Cài đặt'),
                  ),
                ),
                const PopupMenuItem(
                  value: 'logout',
                  child: ListTile(
                    leading: Icon(Icons.logout, color: Colors.red),
                    title: Text('Đăng xuất'),
                  ),
                ),
              ],
            )
                : TextButton(
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/login');
              },
              child: const Text(
                'Đăng nhập',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          )
        ],

      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Viết truyện mới',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            Text(
              'Mỗi hành trình đều bắt đầu từ một trang giấy trắng – ta viết cùng nhau.',
              style: TextStyle(color: Colors.grey[700]),
            ),
            const SizedBox(height: 12),
            Center(
              child: ElevatedButton.icon(
                onPressed: () => Navigator.pushNamed(context, '/write'),
                icon: const Icon(Icons.edit),
                label: const Text('Bắt đầu từ đây'),
              ),
            ),
            const Divider(height: 32, color: Colors.red),
            const Text(
              'Truyện của bạn',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _loadUserInfo() async {
    final username = await UserSession.username;
    final avatar = await UserSession.avatar;
    final createdAt = await UserSession.createdAt;
    final userId = await UserSession.userId;

    setState(() {
      _username = username;
      _avatarUrl = avatar?.isNotEmpty == true ? avatar : null;
      _createdAt = createdAt;
      _isLoggedIn = userId != null;
    });
  }

  Future<void> _logout() async {
    await UserSession.logout();
    await ref.read(savedBooksProvider.notifier).load();

    if (mounted) {
      Navigator.pushReplacementNamed(context, '/');
    }
  }
}
