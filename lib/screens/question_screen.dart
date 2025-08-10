import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:zoo_tune/data/questions.dart';
import 'package:zoo_tune/models/question_model.dart';

class QuestionScreen extends StatefulWidget {
  const QuestionScreen({super.key, required this.onSelectAnswer});
  final void Function(String) onSelectAnswer;

  @override
  State<QuestionScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<QuestionScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  bool isPlaying = false;
  int currentQuestionIndex = 0;
  final AudioPlayer _audioPlayer = AudioPlayer();

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync:
          this, // its work is to stop the animation when the widget is not visible
      duration: const Duration(seconds: 1),
    );

    _scaleAnimation = Tween<double>(begin: 0.2, end: 1.3).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    // Stop animation when audio completes
    _audioPlayer.onPlayerComplete.listen((event) {
      _animationController.stop();
      setState(() {
        isPlaying = false;
      });
    });
  }

  void answerQuestion(String selectedAnswers) {
    widget.onSelectAnswer(selectedAnswers);
    // move to the next question if available
    if (currentQuestionIndex < questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
      });
    }
  }

  void playAudio(String path) async {
    if (isPlaying) {
      await _audioPlayer.stop();
      _animationController.stop();
      setState(() => isPlaying = false);
    } else {
      try {
        await _audioPlayer.play(AssetSource(path));
        _animationController.repeat(reverse: true);
        setState(() => isPlaying = true);
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Cannot Play Audio'),
            behavior: SnackBarBehavior.floating,
            backgroundColor: Colors.green,
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final QuizQuestion question = questions[currentQuestionIndex];
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Container(
        height: height,
        width: width,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.green, Colors.yellow],
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 60),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                question.text,
                style: GoogleFonts.lato(
                  color: Colors.white,
                  fontSize: 22,
                  decoration: TextDecoration.none,
                ),
              ),
            ), 
            const SizedBox(height: 30),
            GestureDetector(
              onTap: () => playAudio(question.audiopath),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  if (isPlaying)
                    ScaleTransition(
                      scale: _scaleAnimation,
                      child: Container(
                        height: 100,
                        width: 100,
                        decoration: const BoxDecoration(
                          color: Colors.greenAccent,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.green,
                    child: Icon(
                      isPlaying ? Icons.pause : Icons.play_arrow,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 12,
                ),
                itemCount: question.answers.length,
                itemBuilder: (context, index) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () => answerQuestion(question.answers[index]),
                        child: CircleAvatar(
                          radius: 50,
                          backgroundImage: AssetImage(question.images[index]),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        question.answers[index],
                        style: GoogleFonts.lato(
                          color: Colors.white,
                          fontSize: 16,
                          decoration: TextDecoration.none,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
