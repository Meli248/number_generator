import 'package:material_ui/material_ui.dart';
import 'package:number_generator/model/number_generator_model.dart';

class NumberGeneratorPage extends StatefulWidget {
  const NumberGeneratorPage({super.key});

  @override
  State<NumberGeneratorPage> createState() => _NumberGeneratorPageState();
}

class _NumberGeneratorPageState extends State<NumberGeneratorPage> {
  final NumberGeneratorModel model = NumberGeneratorModel();

  @override
  void initState() {
    super.initState();
    model.generateNumbers();
  }

  void onBoxTap(bool isLeft) {
    setState(() {
      model.selectNumber(isLeft: isLeft);
    });
  }

  void playAgain() {
    setState(() {
      model.reset();
    });
  }

  Widget numberBox(int number, VoidCallback? onPressed) {
    return SizedBox(
      width: 130,
      height: 130,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          disabledBackgroundColor: Colors.grey.shade300,
          disabledForegroundColor: Colors.grey,
          side: const BorderSide(color: Colors.black, width: 2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6),
          ),
          padding: EdgeInsets.zero,
        ),
        child: Text(
          '$number',
          style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool finished = model.isFinished;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Numbers Generator'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  numberBox(
                    model.leftNumber,
                    finished ? null : () => onBoxTap(true),
                  ),
                  const SizedBox(width: 28),
                  numberBox(
                    model.rightNumber,
                    finished ? null : () => onBoxTap(false),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              const Text(
                'Result',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Correct : ${model.correct}',
                style: const TextStyle(fontSize: 20),
              ),
              const SizedBox(height: 6),
              Text(
                'Incorrect : ${model.incorrect}',
                style: const TextStyle(fontSize: 20),
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 150,
                child: finished
                    ? Column(
                        children: [
                          Text(
                            model.hasWon ? 'You Won' : 'You Lose',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: model.hasWon ? Colors.green : Colors.red,
                            ),
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: playAgain,
                            child: const Text('Play Again'),
                          ),
                        ],
                      )
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}