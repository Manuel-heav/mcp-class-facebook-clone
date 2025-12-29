import 'package:flutter/material.dart';

class PostCard extends StatelessWidget {
  final String name;
  final String time;
  final String text;
  final String avatar;

  const PostCard({
    super.key,
    required this.name,
    required this.time,
    required this.text,
    required this.avatar,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _PostHeader(name: name, time: time, avatar: avatar),
          const SizedBox(height: 12),
          Text(text, style: const TextStyle(height: 1.4, fontSize: 15)),
          const SizedBox(height: 12),
          Divider(color: Colors.grey.shade300),
          const _PostActions(),
        ],
      ),
    );
  }
}

class _PostHeader extends StatelessWidget {
  final String name;
  final String time;
  final String avatar;

  const _PostHeader({
    required this.name,
    required this.time,
    required this.avatar,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 20,
          backgroundColor: const Color(0xFF1877F2),
          child: Text(
            avatar,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name,
                  style: const TextStyle(fontWeight: FontWeight.w600)),
              Text(
                time,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
        const Icon(Icons.more_horiz),
      ],
    );
  }
}

class _PostActions extends StatelessWidget {
  const _PostActions();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: const [
        _ActionButton(icon: Icons.thumb_up_alt_outlined, label: "Like"),
        _ActionButton(icon: Icons.comment_outlined, label: "Comment"),
        _ActionButton(icon: Icons.share_outlined, label: "Share"),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;

  const _ActionButton({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: () {},
      icon: Icon(icon, color: Colors.grey),
      label: Text(label, style: const TextStyle(color: Colors.grey)),
    );
  }
}

