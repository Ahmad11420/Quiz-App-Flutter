import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:zoo_tune/data/questions.dart';

class ResultScreen extends StatefulWidget {
  const ResultScreen({
    super.key,
    required this.onRestart,
    required this.chooseAnswer,
  });
  final void Function() onRestart;
  final List<String> chooseAnswer;

  List<Map<String, Object>> get summaryData {
    final List<Map<String, Object>> summary = [];

    for (var i = 0; i < chooseAnswer.length; i++) {
      summary.add({
        'question_index': i,
        'question': questions[i].answers,
        'correct_answer': questions[i].correctAnswer,
        'user_answer': chooseAnswer[i],
      });
    }
    return summary;
  }

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  @override
  Widget build(BuildContext context) {
    //  double height = MediaQuery.of(context).size.height;
    //   double width = MediaQuery.of(context).size.width;
    final noOfTotalQuestions = questions.length;
    final noOfCorrectAnswers = widget.summaryData
        .where((data) => data["user_answer"] == data["correct_answer"])
        .length;
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Colors.green, Colors.yellow],
                    ),
                  ),
                ),
                Center(
                  child: Text(
                    "Your $noOfCorrectAnswers Answers are correct out of $noOfTotalQuestions ",
                    style: GoogleFonts.lato(
                      color: Colors.white,
                      fontSize: 18,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 140.0, top: 450),
                  child: FilledButton(
                    onPressed: widget.onRestart,
                    child: Text('Restart '),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
