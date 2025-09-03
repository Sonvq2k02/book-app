import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'ui/home/home_page.dart';
import 'ui/library/library_page.dart';
import 'ui/login/login_page.dart';
import 'ui/search/search_page.dart';
import 'ui/user/user_page.dart';
import '../../../../providers/theme_provider.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget  {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeNotifierProvider);
    return MaterialApp(
      title: 'Demo App Đọc Sách',
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: themeMode,
      debugShowCheckedModeBanner: false,
      home: const NovelHomePage(),
      routes: {'/home': (context) => const NovelHomePage(), // Trang danh sách truyện
        '/login': (context) => const LoginPage(),     },
    );
  }
}

class NovelHomePage extends StatefulWidget {
  const NovelHomePage({super.key});

  @override
  State<NovelHomePage> createState() => _NovelHomePage();
}

class _NovelHomePage extends State<NovelHomePage> {
  final List<Widget> _screens = [
    const HomePage(),
    const SearchPage(),
    LibraryPage(),
    const UserPage(),
  ];
  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      //navigationBar: CupertinoNavigationBar(middle: Text('Novel')),
      child: CupertinoTabScaffold(
        tabBar: CupertinoTabBar(
          backgroundColor: Theme.of(context).colorScheme.inverseSurface,
          activeColor: Colors.blue,
          inactiveColor: Colors.grey,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
            BottomNavigationBarItem(
              icon: Icon(Icons.library_books),
              label: 'Library',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'User'),
          ],
        ),
        tabBuilder: (BuildContext context, int index) {
          return _screens[index];
        },
      ),
    );
  }
}
