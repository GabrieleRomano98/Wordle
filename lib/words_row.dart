import 'package:flutter/material.dart';

class WordsRow extends StatefulWidget {
  final List<String> words;
  final String solution;
  final int counter;
  final Color currentWordColor;

  const WordsRow({super.key, required this.words, required this.solution, required this.counter, required this.currentWordColor});

  @override
  State<WordsRow> createState() => _WordsRowState();
}

class _WordsRowState extends State<WordsRow> {
  @override
  void didUpdateWidget(covariant WordsRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.words != widget.words) {
      setState(() {});
    }
  }

  List<List> _generateLettersColorsMap() {
    List<List> lettersColorsMap = [];
    for(int i = 0; i < widget.words.length; i++) {
      lettersColorsMap.add([]);
      String solution = widget.solution;
      String currentWord = widget.words[i];
      for(int j = 0; j < currentWord.length; j++) {
        String letter = currentWord[j];
        if(i >= widget.counter) {
          lettersColorsMap[i].add([letter, Colors.white, i==widget.counter]);
          continue;
        }
        else if (letter == solution[j]) {
          lettersColorsMap[i].add([letter, Colors.green, false]);
          solution = solution.replaceFirst(letter, ' ');
        } else if (solution.contains(letter)) {
          int index = solution.indexOf(letter);
          while(index != -1 && currentWord[index] == letter && index < solution.length) {
            index = solution.indexOf(letter, index + 1);
          }
          if(index == -1) {
            lettersColorsMap[i].add([letter, Colors.grey, false]);
            continue;
          }
          lettersColorsMap[i].add([letter, Colors.yellow, false]);
          solution = solution.replaceFirst(letter, ' ', index);
        } else {
          lettersColorsMap[i].add([letter, Colors.grey, false]);
        }
      }
    }
    return lettersColorsMap;
  }

  @override
  Widget build(BuildContext context) {;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: _generateLettersColorsMap().map((pair) => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: pair.map((letterColor) => Padding(
          padding: EdgeInsets.all(2),
          child: SizedBox(
            width: 60,
            height: 60,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              decoration: BoxDecoration(
                color: letterColor[2] ? widget.currentWordColor : letterColor[1],
                border: Border.all(color: Colors.black, width: 1),
              ),
              child: Center(
                child: Text(
                  letterColor[0],
                  style: TextStyle(fontSize: 32, color: Colors.black),
                ),
              ),
            ),
          ),
        )).toList(),
      )).toList(),
    );
  }
}
