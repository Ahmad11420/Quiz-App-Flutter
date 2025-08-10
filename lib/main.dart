import 'package:flutter/material.dart';
import 'package:zoo_tune/data/questions.dart';
import 'package:zoo_tune/screens/Counter.dart';
import 'package:zoo_tune/screens/prac_ani.dart';
import 'package:zoo_tune/screens/prac_animations.dart';
import 'package:zoo_tune/screens/question_screen.dart';
import 'package:zoo_tune/screens/resultScreen.dart';
import 'package:zoo_tune/screens/startScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  var activeScreen = "start-screen";
  List<String> selectedAnswers = [];
  void switchScreen() {
    setState(() {
      activeScreen = "question-screen";
    });
  }

  void chooseAnswer(String answer) {
    selectedAnswers.add(answer);
    print(selectedAnswers);

    if (selectedAnswers.length == questions.length) {
      setState(() {
        activeScreen = 'result-screen';
      });
    }
  }

  void onRestart() {
    setState(() {
      selectedAnswers = [];

      activeScreen = 'start-screen';
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget screenWidget = Startscreen(startQuiz: switchScreen);
    if (activeScreen == "question-screen") {
      screenWidget = QuestionScreen(onSelectAnswer: chooseAnswer);
    }
    if (activeScreen == 'result-screen') {
      screenWidget = ResultScreen(
        onRestart: onRestart,
        chooseAnswer: selectedAnswers,
      );
    }
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Counter(),
    );
  }
}
