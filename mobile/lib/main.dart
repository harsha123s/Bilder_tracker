import 'package:flutter/material.dart';

void main() {
  runApp(const BuildWiseApp());
}

class BuildWiseApp extends StatelessWidget {
  const BuildWiseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BuildWise',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      home: const Scaffold(
        body: Center(
          child: Text('BuildWise shell ready'),
        ),
      ),
    );
  }
}
