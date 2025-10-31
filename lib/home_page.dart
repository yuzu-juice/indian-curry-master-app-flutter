// lib/home_page.dart

import 'package:flutter/material.dart';
import 'quiz_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 背景色をオレンジ系のグラデーションに設定
      backgroundColor: Colors.orange.shade50,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 【ここがポイント】StatefulWidgetであるAnimatedCurryIconを呼び出す
            const AnimatedCurryIcon(),

            const SizedBox(height: 20),

            // アプリのタイトル
            const Text(
              'インドカレー・マスター',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 68, 40, 30),
              ),
            ),
            const SizedBox(height: 10),

            // アプリの説明
            const Text(
              '君は真のカレー通か？',
              style: TextStyle(fontSize: 18, color: Colors.brown),
            ),

            const SizedBox(height: 50), // スペース調整
            // クイズ開始ボタン
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    // 遷移先を指定
                    builder: (context) => const QuizPage(),
                  ),
                );
              },
              icon: const Icon(Icons.play_arrow),
              label: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Text('クイズを始める', style: TextStyle(fontSize: 20)),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orangeAccent, // ボタンの背景色
                foregroundColor: Colors.white, // テキストとアイコンの色
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10), // 角丸
                ),
                elevation: 5, // 影の濃さ
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AnimatedCurryIcon extends StatefulWidget {
  const AnimatedCurryIcon({super.key});

  @override
  State<AnimatedCurryIcon> createState() => _AnimatedCurryIconState();
}

class _AnimatedCurryIconState extends State<AnimatedCurryIcon>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _animation = Tween<double>(
      begin: 1.0,
      end: 1.2,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _animation,
      child: const Text('🍛', style: TextStyle(fontSize: 120)),
    );
  }
}
