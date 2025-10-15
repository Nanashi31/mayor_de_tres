import 'package:flutter/material.dart';
import 'package:mayor_de_tres/core/theme/app_theme.dart';
import 'package:mayor_de_tres/features/evaluador/presentation/pages/evaluador_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mayor de Tres',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      home: EvaluadorPage(),
    );
  }
}
