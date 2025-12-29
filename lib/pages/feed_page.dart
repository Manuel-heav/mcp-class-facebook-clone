import 'package:flutter/material.dart';
import 'package:school/widgets/post_card.dart';

class FeedPage extends StatelessWidget {
  const FeedPage({super.key});

  final posts = const [
    {
      "name": "John Doe",
      "time": "2h",
      "text": "Flutter UI is getting easier every day 🔥",
      "avatar": "J"
    },
    {
      "name": "Sara Ahmed",
      "time": "5h",
      "text": "Building a Facebook clone for class 😅",
      "avatar": "S"
    },
    {
      "name": "Alex Brown",
      "time": "1d",
      "text": "Dark mode or light mode? What do you prefer?",
      "avatar": "A"
    },
    {
      "name": "Emily Chen",
      "time": "2d",
      "text": "Just deployed my first Flutter app to the App Store! 🚀",
      "avatar": "E"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.only(top: 8),
      itemCount: posts.length,
      itemBuilder: (context, index) {
        return PostCard(
          name: posts[index]["name"]!,
          time: posts[index]["time"]!,
          text: posts[index]["text"]!,
          avatar: posts[index]["avatar"]!,
        );
      },
    );
  }
}

