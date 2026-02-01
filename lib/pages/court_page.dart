import 'package:flutter/material.dart';

class CourtPage extends StatelessWidget {
  const CourtPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quản lý sân Pickleball'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: ListTile(
                leading: const Icon(Icons.location_on),
                title: const Text('Sân số 1'),
                subtitle: const Text('Trạng thái: Sẵn sàng'),
                trailing: Icon(
                  Icons.check_circle,
                  color: Colors.green,
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Sân Pickleball đang hoạt động tốt (MSSV 717)',
                    ),
                  ),
                );
              },
              child: const Text('Kiểm tra trạng thái'),
            ),
          ],
        ),
      ),
    );
  }
}
