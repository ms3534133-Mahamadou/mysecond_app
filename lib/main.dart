import 'package:flutter/material.dart';
import 'page/connexion.dart';

void main() {
  runApp(const MonApplication());
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Application OTP',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const Connexion(),
    );
  }
}