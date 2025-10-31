// main.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'インドカレー・クイズ',
      // デバッグモードのバナーを非表示に
      debugShowCheckedModeBanner: false,

      // アプリ全体のテーマ設定
      theme: ThemeData(
        primarySwatch: Colors.orange,
        textTheme:
            GoogleFonts.mPlusRounded1cTextTheme(
              Theme.of(context).textTheme,
            ).copyWith(
              bodyMedium: const TextStyle(
                color: Color.fromARGB(255, 68, 40, 30),
              ),
            ),
      ),
      home: const HomePage(),
    );
  }
}
