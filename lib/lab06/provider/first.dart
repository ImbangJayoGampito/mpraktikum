import 'package:appmob/lab06/provider/second.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:appmob/lab06/model/counter.dart';

class FirstPage extends StatelessWidget {
  const FirstPage({super.key});
  @override
  Widget build(BuildContext context) {
    final counter = context.watch<CounterModel>();
    return Scaffold(
      appBar: AppBar(title: Text('Halaman 1')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Nilai Counter Saat Ini:', style: TextStyle(fontSize: 20)),
            Text(
              '${counter.count}',
              style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: counter.decrement, child: Text('-')),
                SizedBox(width: 20),
                ElevatedButton(onPressed: counter.increment, child: Text('+')),
              ],
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SecondPage()),
              ),
              child: Text('Lihat di Halaman 2'),
            ),
          ],
        ),
      ),
    );
  }
}
