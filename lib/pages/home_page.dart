import 'package:flutter/material.dart';
import 'package:school/pages/feed_page.dart';
import 'package:school/pages/profile_page.dart';
import 'package:school/services/auth_service.dart';
import 'package:school/pages/login_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;
  final _authService = AuthService();

  final pages = const [
    FeedPage(),
    Center(child: Text("Friends", style: TextStyle(fontSize: 24))),
    Center(child: Text("Videos", style: TextStyle(fontSize: 24))),
    Center(child: Text("Marketplace", style: TextStyle(fontSize: 24))),
    ProfilePage(),
  ];

  Future<void> _showLogoutDialog() async {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Logout'),
          content: const Text('Are you sure you want to logout?'),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                final navigator = Navigator.of(context);
                navigator.pop(); // Close dialog
                _authService.signOut().then((_) {
                  navigator.pushAndRemoveUntil(
                    MaterialPageRoute(builder: (_) => const LoginPage()),
                    (route) => false,
                  );
                });
              },
              child: const Text(
                'Logout',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "facebook",
          style: TextStyle(
            color: Color(0xFF1877F2),
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          _circleIcon(Icons.search),
          _circleIcon(Icons.message),
          PopupMenuButton(
            icon: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.more_vert, size: 20),
            ),
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'logout',
                child: Row(
                  children: [
                    Icon(Icons.logout, color: Colors.red),
                    SizedBox(width: 12),
                    Text('Logout', style: TextStyle(color: Colors.red)),
                  ],
                ),
              ),
            ],
            onSelected: (value) {
              if (value == 'logout') {
                _showLogoutDialog();
              }
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: pages[selectedIndex],
      bottomNavigationBar: _bottomNav(),
    );
  }

  Widget _circleIcon(IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () {},
        child: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 20),
        ),
      ),
    );
  }

  Widget _bottomNav() {
    final icons = [
      Icons.home,
      Icons.people,
      Icons.ondemand_video,
      Icons.store,
      Icons.person,
    ];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
          ),
        ],
      ),
      child: Row(
        children: List.generate(icons.length, (index) {
          final selected = selectedIndex == index;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => selectedIndex = index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Icon(
                  icons[index],
                  size: selected ? 28 : 24,
                  color: selected
                      ? const Color(0xFF1877F2)
                      : Colors.grey,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

