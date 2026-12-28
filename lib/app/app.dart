import 'package:flutter/material.dart';

import '../core/theme/laku_theme.dart';

class LakuApp extends StatelessWidget {
  const LakuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Laku',
      debugShowCheckedModeBanner: false,
      theme: LakuTheme.light,
      themeMode: ThemeMode.light,
      home: const Scaffold(body: Center(child: Text('Laku'))),
    );
  }
}
