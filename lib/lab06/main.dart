import 'package:flutter/material.dart';
import 'package:appmob/lab06/home.dart';
import 'package:provider/provider.dart';
import 'package:appmob/lab06/model/counter.dart';
import 'package:appmob/lab06/model/settings.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CounterModel()),
        ChangeNotifierProvider(create: (_) => Settings()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<Settings>();

    return MaterialApp(
      theme: ThemeData.light(useMaterial3: true),
      darkTheme: ThemeData.dark(useMaterial3: true),
      home: const HomeScreen(),
      themeMode: settings.themeMode,
    );
  }
}
