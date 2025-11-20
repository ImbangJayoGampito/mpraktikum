import 'package:flutter/material.dart';
import 'home.dart';

void main() {
  runApp(const Lab07App());
}

class Lab07App extends StatelessWidget {
  const Lab07App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab07 — Widgets',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'NotoSansJP', 
      ),
      home: const HomePage(),
    );
  }
}
