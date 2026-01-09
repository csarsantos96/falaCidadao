import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodels/report_viewmodel.dart';
import 'views/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Injeta o ViewModel para todo o app usar
    return ChangeNotifierProvider(
      create: (_) => ReportViewModel(),
      child: MaterialApp(
        title: 'Cidadão Repórter',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
        ),
        home: const HomeScreen(),
      ),
    );
  }
}