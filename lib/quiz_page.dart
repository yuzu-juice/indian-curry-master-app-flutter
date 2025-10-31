// quiz_page.dart

import 'package:flutter/material.dart';
import 'result_page.dart';
import 'quiz.dart';
import 'quiz_data.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  // 現在表示している問題のインデックスを保持
  int _currentQuestionIndex = 0;
  // 正解数を保持（結果画面への引き渡しに備えて）
  int _score = 0;

  // ----------------------------------------------------
  // 選択肢がタップされたときの処理
  // ----------------------------------------------------
  void _answerQuestion(String selectedAnswer) {
    // 現在の問題データを取得
    final currentQuiz = quizData[_currentQuestionIndex];
    // 正誤判定
    final isCorrect = selectedAnswer == currentQuiz.correctAnswer;

    // スコアの更新
    if (isCorrect) {
      _score++;
    }
    // 結果ダイアログを表示
    _showResultDialog(isCorrect, selectedAnswer, currentQuiz);
  }

  // ----------------------------------------------------
  // 正解・不正解ダイアログの表示
  // ----------------------------------------------------
  void _showResultDialog(
    bool isCorrect,
    String selectedAnswer,
    Quiz currentQuiz,
  ) {
    showDialog(
      context: context,
      barrierDismissible: false, // ダイアログの外側をタップしても閉じない
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.0),
          ),
          title: Row(
            children: [
              Icon(
                isCorrect ? Icons.check_circle : Icons.cancel,
                color: isCorrect ? Colors.green : Colors.red,
                size: 30,
              ),
              const SizedBox(width: 10),
              Text(
                isCorrect ? '正解！' : '不正解…',
                style: TextStyle(
                  color: isCorrect ? Colors.green : Colors.red,
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              ),
            ],
          ),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                // isCorrect が false の場合にのみ「正解は...」を表示
                if (!isCorrect)
                  Text(
                    '正解は「${currentQuiz.correctAnswer}」',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                const SizedBox(height: 10),
                Text(
                  currentQuiz.explanation,
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text(
                '次へ',
                style: TextStyle(fontSize: 18, color: Colors.blueAccent),
              ),
              onPressed: () {
                Navigator.of(context).pop(); // ダイアログを閉じる
                _goToNextQuestion(); // 次の問題へ
              },
            ),
          ],
        );
      },
    );
  }

  // ----------------------------------------------------
  // 次の問題へ進む、または結果画面へ遷移する
  // ----------------------------------------------------
  void _goToNextQuestion() {
    // 状態を更新してUIを再描画
    setState(() {
      // 最後の問題でなければ、次の問題へ
      if (_currentQuestionIndex < quizData.length - 1) {
        _currentQuestionIndex++;
      } else {
        // 最後の問題なら結果画面へ遷移
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) =>
                ResultPage(score: _score, totalQuestions: quizData.length),
          ),
        );
      }
    });
  }

  // ----------------------------------------------------
  // 画面のビルド
  // ----------------------------------------------------
  @override
  Widget build(BuildContext context) {
    // 現在の問題データを取得
    final currentQuiz = quizData[_currentQuestionIndex];
    // 選択肢をシャッフル
    final shuffledAnswers = List<String>.from(currentQuiz.incorrectAnswers)
      ..add(currentQuiz.correctAnswer)
      ..shuffle();

    return Scaffold(
      backgroundColor: Colors.orange.shade50,
      appBar: AppBar(
        title: Text('第${_currentQuestionIndex + 1}問 / ${quizData.length}問'),
        backgroundColor: Colors.orange.shade800,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false, // 戻るボタンを非表示
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Card(
            elevation: 8,
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16.0),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // 問題文
                  Text(
                    currentQuiz.question,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 22.0,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 68, 40, 30),
                    ),
                  ),
                  const SizedBox(height: 24.0),
                  // 選択肢ボタン
                  ...shuffledAnswers.map((answer) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: ElevatedButton(
                        onPressed: () => _answerQuestion(answer),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orangeAccent,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          textStyle: const TextStyle(fontSize: 18),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          elevation: 3,
                        ),
                        child: Text(answer),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
