import 'package:flutter/material.dart';

class LakuApp extends StatelessWidget {
  const LakuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Laku',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, brightness: Brightness.light),
      themeMode: ThemeMode.light,
      home: const Scaffold(body: Center(child: Text('Laku'))),
    );
  }
}
