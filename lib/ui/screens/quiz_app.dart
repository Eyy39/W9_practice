import 'package:flutter/material.dart';
import 'package:w9_practice/model/question.dart';
// import 'package:w9_practice/ui/screens/questions/question_screen.dart';
import 'package:w9_practice/ui/screens/result/result_screen.dart';

import '../../service/quiz_service.dart';
import '../theme/theme.dart';
import 'welcome/welcome_screen.dart';
import 'questions/question_screen.dart';

class QuizApp extends StatefulWidget {
  final QuizService quizService;

  const QuizApp({super.key, required this.quizService});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

enum Screens {welcomeScreen , questionScreen, resultScreen}
class _QuizAppState extends State<QuizApp> {
  Screens currentScreen = Screens.welcomeScreen;
  int currentQuestionIndex = 0;
  List<String> selectedAnswers = [];
  
  Question get currentQuestion => widget.quizService.quiz.questions[currentQuestionIndex];
  
  void onStartPressed() {
    // todo: Navigate to the question screen
    setState(() {
      currentQuestionIndex = 0;
      selectedAnswers =[];
      currentScreen = Screens.questionScreen;
    });
  }

  void onAnswerSelected(String answer) {
    // todo: Navigate to the next question
    selectedAnswers.add(answer);
    setState(() {
      if(currentQuestionIndex< widget.quizService.quiz.questions.length-1){
        currentQuestionIndex++;
      }else{
        currentScreen = Screens.resultScreen;
      }
    });
  }

  void onReStartPressed() {
    // todo: Navigate to the welcome screen
    setState(() {
      currentQuestionIndex = 0;
      selectedAnswers = [];
      currentScreen = Screens.welcomeScreen;
    });
  }

  Widget _buildCurrentScreen(){
    switch(currentScreen){
      case Screens.welcomeScreen: return WelcomeScreen(title: widget.quizService.quiz.title, onStartPresssed: onStartPressed);
      case Screens.questionScreen: return QuestionScreen(onAnswerSelected: onAnswerSelected, question: currentQuestion, );
      case Screens.resultScreen: return ResultScreen(onReStartPressed: onReStartPressed, quiz: widget.quizService.quiz, selectedAnswers: selectedAnswers);

    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body: Center(
          // Temporary welcome screen !! To be updated
          child: _buildCurrentScreen(),
          ),
        ),
      );
  }
}
