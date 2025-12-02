import 'package:flutter/material.dart';
import 'package:appmob/lab09/local_storage/local_storage.dart';
import 'package:appmob/lab09/auth/login.dart';
import 'package:appmob/lab09/note/note.dart';
import 'package:appmob/lab09/user/user.dart';
import 'package:appmob/lab09/todo/todo.dart';
import 'package:appmob/lab09/db/db_helper.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            _buildButton(context, 'Note', Icons.note, () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Note()),
              );
            }),
            _buildButton(context, 'User', Icons.person, () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const User()),
              );
            }),
            _buildButton(context, 'Todo', Icons.check_circle, () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Todo()),
              );
            }),
            _buildButton(context, 'Reset DB', Icons.refresh, () async {
              DBHelper db = DBHelper();
              await db.resetAppDatabase();

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Database has been reset')),
              );
            }),
            _buildButton(context, 'Log Out', Icons.logout, () {
              // Handle logout
              LocalStorage.clear();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const Login()),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildButton(
    BuildContext context,
    String label,
    IconData icon,
    VoidCallback onPressed,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          icon: Icon(icon, size: 20),
          label: Text(label, style: const TextStyle(fontSize: 16)),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: onPressed,
        ),
      ),
    );
  }
}
