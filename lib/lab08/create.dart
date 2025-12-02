import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:toastification/toastification.dart';

Future<void> createPost() async {
  final response = await http.post(
    Uri.parse('https://dummyjson.com/users/add'),
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({'firstName': 'John', 'lastName': 'Doe', 'age': 20}),
  );
  if (response.statusCode == 201) {
    print('Data berhasil dikirim');
  } else {
    throw Exception('Gagal mengirim data');
  }
}

class Create extends StatefulWidget {
  const Create({super.key});
  @override
  State<Create> createState() => _CreateState();
}

class _CreateState extends State<Create> {
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  Future<void> createPost() async {
    if (_firstNameController.text.isEmpty ||
        _lastNameController.text.isEmpty ||
        _ageController.text.isEmpty) {
      toastification.show(
        context: context,
        type: ToastificationType.warning,
        style: ToastificationStyle.fillColored,
        title: const Text('Peringatan'),
        description: const Text('Semua field harus diisi!'),
        autoCloseDuration: const Duration(seconds: 4),
                alignment: Alignment.bottomCenter,
      );
      return;
    }
    int? age = int.tryParse(_ageController.text);
    if (age == null) {
      toastification.show(
        context: context,
        type: ToastificationType.warning,
        style: ToastificationStyle.fillColored,
        title: const Text('Umur tidak valid'),
        description: const Text('Masukkan Umur yang valid!'),
        autoCloseDuration: const Duration(seconds: 4),
                alignment: Alignment.bottomCenter,
      );
      return;
    }
    final response = await http.post(
      Uri.parse('https://dummyjson.com/users/add'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'firstName': _firstNameController.text,
        'lastName': _lastNameController.text,
        'age': age,
      }),
    );
    if (response.statusCode == 201) {
      toastification.show(
        context: context,
        title: Text('Data telah berhasil disimpan!'),
        style: ToastificationStyle.flatColored,
        autoCloseDuration: const Duration(seconds: 5),
        alignment: Alignment.bottomCenter,
      );
    } else {
      toastification.show(
        context: context,
        title: Text('Error'),
        description: Text('Error dengan kode ${response.statusCode}'),
        autoCloseDuration: const Duration(seconds: 5),
        alignment: Alignment.bottomCenter,
        style: ToastificationStyle.flatColored,
        primaryColor: Color.fromRGBO(200, 10, 10, 1.0),
      );
      throw Exception('Gagal mengirim data');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                controller: _firstNameController,
                decoration: const InputDecoration(
                  labelText: 'First Name',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _lastNameController,
                decoration: const InputDecoration(
                  labelText: 'Last Name',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _ageController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Umur',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: createPost,
                child: const Text('Kirim Data'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
