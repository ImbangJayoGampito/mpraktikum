import 'package:flutter/material.dart';
import 'package:appmob/lab06/local.dart';
import 'package:appmob/lab06/provider/first.dart';
import 'package:appmob/lab06/provider/second.dart';
import 'package:appmob/lab06/provider/settings.dart';
import 'package:appmob/lab06/model/settings.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _navigateTo(BuildContext context, Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text('Home Menu')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => _navigateTo(context, ParentWidget()),
              child: Text('Local'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => _navigateTo(context, FirstPage()),
              child: Text("Ubah global state"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => _navigateTo(context, SecondPage()),
              child: Text('Lihat global state'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => _navigateTo(context, SettingsScreen()),
              child: Text('Settings'),
            ),
          ],
        ),
      ),
    );
  }
}
