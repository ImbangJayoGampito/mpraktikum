import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:appmob/lab06/model/counter.dart';
import 'package:appmob/lab06/provider/first.dart';
import 'package:appmob/lab06/provider/second.dart';
class SecondPage extends StatelessWidget {
  const SecondPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Halaman 2')),
      body: Center(
        child: Consumer<CounterModel>(
          builder: (context, counter, child) => Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Counter yang sama ditampilkan di halaman ini:',
                style: TextStyle(fontSize: 18),
              ),
              Text(
                '${counter.count}',
                style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: counter.reset,
                child: Text('Reset Counter'),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: Text('Kembali ke Halaman 1'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
