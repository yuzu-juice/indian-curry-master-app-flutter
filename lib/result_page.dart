// result_page.dart

import 'package:flutter/material.dart';
import 'home_page.dart'; // HomePageへの参照を追加

/// クイズの結果を表示する画面
class ResultPage extends StatelessWidget {
  final int score; // 正解数
  final int totalQuestions; // 全問題数

  const ResultPage({
    super.key,
    required this.score,
    required this.totalQuestions,
  });

  // スコアに応じたメッセージを返すヘルパー関数
  String getResultMessage(int score, int totalQuestions) {
    double percentage = (score / totalQuestions) * 100;
    if (percentage == 100) {
      return 'お見事！全問正解！\nあなたは真のインドカレー・マスターです！';
    } else if (percentage >= 80) {
      return '素晴らしい！\nかなりのカレー通ですね！';
    } else if (percentage >= 50) {
      return 'まずまずの結果です。\n次こそ全問正解を目指しましょう！';
    } else {
      return 'もう少し頑張りましょう！\n美味しいカレーを食べてリベンジ！';
    }
  }

  @override
  Widget build(BuildContext context) {
    // スコアに応じたメッセージを取得
    final message = getResultMessage(score, totalQuestions);

    return Scaffold(
      backgroundColor: Colors.orange.shade50,
      appBar: AppBar(
        title: const Text('クイズ結果'),
        backgroundColor: Colors.orange.shade800,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false, // 戻るボタンを非表示
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                '正解率',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.brown,
                ),
              ),
              const SizedBox(height: 16),
              // スコア表示
              Text(
                '$score / $totalQuestions',
                style: TextStyle(
                  fontSize: 72,
                  fontWeight: FontWeight.bold,
                  color: Colors.orange.shade800,
                ),
              ),
              const SizedBox(height: 24),
              // 評価メッセージ
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w500,
                  color: Color.fromARGB(255, 68, 40, 30),
                ),
              ),
              const SizedBox(height: 48),

              // ホームに戻るボタン
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    // 遷移先の画面 (新しい HomePage)
                    MaterialPageRoute(builder: (context) => const HomePage()),
                    // ルートを削除する条件: (route) => false
                    // この条件は常に偽を返すため、すべての過去のルート（HomePage, QuizPage, ResultPage）が削除されます。
                    (Route<dynamic> route) => false,
                  );
                },
                icon: const Icon(Icons.home),
                label: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  child: Text('ホームに戻る', style: TextStyle(fontSize: 18)),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orangeAccent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
