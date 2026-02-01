import 'package:flutter/material.dart';
import 'layout/main_layout.dart';

void main() {
  runApp(const ManagePickleballApp());
}

class ManagePickleballApp extends StatelessWidget {
  const ManagePickleballApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ManagePickleball',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.green,
      ),
      home: const MainLayout(),
    );
  }
}
