import 'package:flutter/material.dart';

class ParentWidget extends StatefulWidget {
  const ParentWidget({super.key});
  @override
  State<ParentWidget> createState() => _ParentWidgetState();
}

class _ParentWidgetState extends State<ParentWidget> {
  int _counter = 0;
  void _updateCounter(int newValue) {
    setState(() {
      _counter = newValue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Permasalahan State Lokal")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Nilai Counter: $_counter', style: TextStyle(fontSize: 24)),
            SizedBox(height: 16),
            ChildWidget(
              counter: _counter,
              onUpdate: _updateCounter, // passing callback ke anak
            ),
          ],
        ),
      ),
    );
  }
}

class ChildWidget extends StatelessWidget {
  final int counter;
  final Function(int) onUpdate;
  const ChildWidget({required this.counter, required this.onUpdate, super.key});
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () => onUpdate(counter + 1),
      child: Text('Tambah (+1)'),
    );
  }
}
