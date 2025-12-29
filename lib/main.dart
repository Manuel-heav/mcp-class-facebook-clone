import 'package:flutter/material.dart';

void main() {
  runApp(const FacebookClone());
}

class FacebookClone extends StatelessWidget {
  const FacebookClone({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}

/* ---------------- SPLASH ---------------- */

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Text(
          "facebook",
          style: TextStyle(
            color: Color(0xFF1877F2),
            fontSize: 42,
            fontWeight: FontWeight.bold,
            letterSpacing: -1,
          ),
        ),
      ),
    );
  }
}

/* ---------------- HOME ---------------- */

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  final pages = const [
    FeedPage(),
    Center(child: Text("Friends")),
    Center(child: Text("Videos")),
    Center(child: Text("Marketplace")),
    Center(child: Text("Profile")),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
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
        ],
      ),
      body: pages[selectedIndex],
      bottomNavigationBar: _bottomNav(),
    );
  }

  Widget _circleIcon(IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: CircleAvatar(
        backgroundColor: Colors.grey[200],
        child: Icon(icon, color: Colors.black),
      ),
    );
  }

  Widget _bottomNav() {
    return Container(
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Colors.grey, width: 0.3)),
        color: Colors.white,
      ),
      child: Row(
        children: List.generate(5, (index) {
          final icons = [
            Icons.home,
            Icons.people,
            Icons.ondemand_video,
            Icons.store,
            Icons.person,
          ];

          return Expanded(
            child: InkWell(
              onTap: () {
                setState(() => selectedIndex = index);
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    height: 3,
                    color: selectedIndex == index
                        ? const Color(0xFF1877F2)
                        : Colors.transparent,
                  ),
                  const SizedBox(height: 8),
                  Icon(
                    icons[index],
                    color: selectedIndex == index
                        ? const Color(0xFF1877F2)
                        : Colors.grey,
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

/* ---------------- FEED ---------------- */

class FeedPage extends StatelessWidget {
  const FeedPage({super.key});

  final posts = const [
    {
      "name": "John Doe",
      "time": "2h",
      "text": "Flutter UI is getting easier every day 🔥"
    },
    {
      "name": "Sara Ahmed",
      "time": "5h",
      "text": "Building a Facebook clone for class 😅"
    },
    {
      "name": "Alex Brown",
      "time": "1d",
      "text": "Dark mode or light mode?"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        return PostCard(
          name: posts[index]["name"]!,
          time: posts[index]["time"]!,
          text: posts[index]["text"]!,
        );
      },
    );
  }
}

/* ---------------- POST CARD ---------------- */

class PostCard extends StatelessWidget {
  final String name;
  final String time;
  final String text;

  const PostCard({
    super.key,
    required this.name,
    required this.time,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      color: Colors.white,
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                backgroundColor: Colors.grey,
                child: Icon(Icons.person, color: Colors.white),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name,
                      style:
                      const TextStyle(fontWeight: FontWeight.w600)),
                  Text(time,
                      style: const TextStyle(
                          fontSize: 12, color: Colors.grey)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(text),
          const SizedBox(height: 10),
          const Divider(height: 1),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: const [
              _PostAction(icon: Icons.thumb_up_alt_outlined, label: "Like"),
              _PostAction(icon: Icons.comment_outlined, label: "Comment"),
              _PostAction(icon: Icons.share_outlined, label: "Share"),
            ],
          ),
        ],
      ),
    );
  }
}

class _PostAction extends StatelessWidget {
  final IconData icon;
  final String label;

  const _PostAction({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: () {},
      icon: Icon(icon, color: Colors.grey),
      label: Text(label, style: const TextStyle(color: Colors.grey)),
    );
  }
}
