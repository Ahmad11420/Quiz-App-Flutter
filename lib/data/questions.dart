import 'package:zoo_tune/models/question_model.dart';

const List<QuizQuestion> questions = [
  QuizQuestion(
    "Guess the sound of animal ?", //Text
    ["Bear", "Cat", "Squirrel", "Rat"], // answers options
    [
      "assets/bear.jpg",
      "assets/cat.jpg",
      "assets/squirrel.jpg",
      "assets/rat.jpg",
    ], // images lit
    "squirrel.mp3", // audio path
    "Squirrel", // correct answer
  ),
  QuizQuestion(
    "Guess the sound of animal ?",
    ["Cat", "Bear", "Squirrel", "Rat"], // answers options
    [
      "assets/cat.jpg",
      "assets/squirrel.jpg",
      "assets/bear.jpg",
      "assets/rat.jpg",
    ], // images lit
    "cat_sound.mp3", // audio path
    "Cat", // correct answer
  ),
  QuizQuestion(
    "Guess the sound of animal ?",
    ["Rat", "Bear", "Cat", "Squirrel"], // answers options
    [
      "assets/rat.jpg",
      "assets/bear.jpg",
      "assets/cat.jpg",
      "assets/squirrel.jpg",
    ], // images lit
    "rat.mp3", // audio path
    "Rat", // correct answer
  ),
  QuizQuestion(
    "Guess the sound of animal ?",
    ["Cat", "Bear", "Rabbit", "Squirrel"], // answers options
    [
      "assets/cat.jpg",
      "assets/bear.jpg",
      "assets/rabbit.jpg",
      "assets/squirrel.jpg",
    ], // images lit
    "rabbit.mp3", // audio path
    "Rabbit", // correct answer
  ),
];
