import 'package:flutter/material.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const SiberRehberApp());
}

class SiberRehberApp extends StatelessWidget {
  const SiberRehberApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Siber Güvenlik Araçları',
      debugShowCheckedModeBanner: false, 
      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
        scaffoldBackgroundColor: Colors.grey[100], 
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blueGrey,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: const HomePage(), 
    );
  }
}