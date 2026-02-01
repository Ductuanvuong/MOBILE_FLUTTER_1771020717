import 'package:flutter/material.dart';

class TournamentScreen extends StatelessWidget {
  const TournamentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Giải đấu')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _TournamentItem(
            name: 'Giải Pickleball Mở rộng',
            status: 'Đang đăng ký',
          ),
          _TournamentItem(
            name: 'Giải Nội bộ CLB',
            status: 'Sắp diễn ra',
          ),
        ],
      ),
    );
  }
}

class _TournamentItem extends StatelessWidget {
  final String name;
  final String status;

  const _TournamentItem({
    required this.name,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.emoji_events, color: Colors.orange),
        title: Text(name),
        subtitle: Text(status),
      ),
    );
  }
}
