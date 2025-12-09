import 'package:adv_basics/data/questions.dart';
import 'package:flutter/material.dart';
import 'package:adv_basics/questions_summary.dart';
import 'package:google_fonts/google_fonts.dart';

class ResultsScreen extends StatelessWidget {
  ResultsScreen({super.key, required this.chosenAnswers, required this.reset});

  final List<String> chosenAnswers;

  final List<Map<String, Object>> summary = [];

  final void Function() reset;

  List<Map<String, Object>> getSummaryData() {
    for (var i = 0; i < chosenAnswers.length; i++) {
      summary.add({
        'question_index': i,
        'question': questions[i].text,
        'correct_answer': questions[i].answers[0],
        'user_answer': chosenAnswers[i],
      });
    }

    return summary;
  }

  @override
  Widget build(context) {
    final data = getSummaryData();

    final questionsNumber = questions.length;
    final numCorrectQuestions = data.where((d) {
      return d['user_answer'] == d['correct_answer'];
    }).length;

    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'You answered $numCorrectQuestions of $questionsNumber questions correctly!',
              style: GoogleFonts.lato(
                color: const Color.fromARGB(255, 166, 136, 219),
                fontSize: 17,
              ),
            ),
            SizedBox(height: 30),
            QuestionsSummary(summaryData: data),
            SizedBox(height: 30),
            TextButton.icon(
              style: TextButton.styleFrom(foregroundColor: Colors.white),
              onPressed: () {
                reset();
              },
              label: Text('Reset quiz!'),
              icon: Icon(Icons.refresh_rounded),
            ),
          ],
        ),
      ),
    );
  }
}
