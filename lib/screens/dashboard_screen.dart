import 'package:flutter/material.dart';
import 'court_screen.dart';
import '../widgets/stat_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Pickleball – MSSV 717'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 16,
              runSpacing: 16,
              children: const [
                StatCard(title: 'Sân', value: '5', icon: Icons.sports_tennis),
                StatCard(title: 'Booking', value: '12', icon: Icons.event),
                StatCard(title: 'Thành viên', value: '20', icon: Icons.people),
                StatCard(title: 'Doanh thu', value: '3.500.000đ', icon: Icons.money),
              ],
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              icon: const Icon(Icons.manage_accounts),
              label: const Text('Quản lý sân Pickleball'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const CourtScreen(),
                  ),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}
