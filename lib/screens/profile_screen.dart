import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cá nhân')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: Colors.green,
              child: Text('T'),
            ),
            title: const Text('Vương Đức Tuấn'),
            subtitle: const Text('MSSV: 717\nLớp: CNTT 17-08'),
          ),
        ),
      ),
    );
  }
}
