import 'package:flutter/material.dart';
import 'package:task_10_local_json/view/user_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Local Json',
      home: UserScreen(),
    );
  }
}
