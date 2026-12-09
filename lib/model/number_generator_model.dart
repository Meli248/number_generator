import 'dart:math';

class NumberGeneratorModel {
  static const int maxRounds = 10;

  final Random _random = Random();

  int leftNumber = 0;
  int rightNumber = 0;
  int correct = 0;
  int incorrect = 0;
  int rounds = 0;

  bool get isFinished => rounds >= maxRounds;

  bool get hasWon => correct > incorrect;

  void generateNumbers() {
    leftNumber = _random.nextInt(100) + 1;
    do {
      rightNumber = _random.nextInt(100) + 1;
    } while (rightNumber == leftNumber);
  }

  void selectNumber({required bool isLeft}) {
    if (isFinished) return;

    final int selected = isLeft ? leftNumber : rightNumber;
    final int other = isLeft ? rightNumber : leftNumber;

    if (selected > other) {
      correct++;
    } else {
      incorrect++;
    }

    rounds++;

    if (!isFinished) generateNumbers();
  }

  void reset() {
    correct = 0;
    incorrect = 0;
    rounds = 0;
    generateNumbers();
  }
}