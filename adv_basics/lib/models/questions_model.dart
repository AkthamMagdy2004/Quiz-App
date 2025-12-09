class QuizQuestion {
  const QuizQuestion(this.text, this.answers);

  final String text;
  final List<String> answers;

  List<String> getShuffledAnswers() {
    final List<String> listCopy = List.of(answers);
    listCopy.shuffle();
    return listCopy;
  }
}
