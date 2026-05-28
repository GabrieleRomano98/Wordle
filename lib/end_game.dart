import 'package:flutter/material.dart';
import 'components/wait_button.dart';

class EndGame extends StatelessWidget {
  final String state;
  final String solution;
  final Future<void> Function() onRestart;
  const EndGame({super.key, required this.state, required this.solution, required this.onRestart});

  @override
  Widget build(BuildContext context) {
    String message = state == 'won' ? 'Congratulations!' : 'Solution: $solution';
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          message,
          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 24),
        WaitingButton(
          onClick: onRestart,
          label: 'Play again ↻',
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            textStyle: const TextStyle(fontSize: 20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            elevation: 2,
          ),
        ),
      ],
    );
  }
}
