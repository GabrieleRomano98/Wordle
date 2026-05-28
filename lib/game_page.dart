import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'yellow_box.dart';
import 'words_row.dart';
import 'end_game.dart';

List<String> getEmptyWords(String solution) {
  return List.generate(6, (_) => String.fromCharCodes(List.generate(solution.length, (_) => ' '.codeUnits[0])));
}

final Map<String, String> languageCodes = {'🇬🇧': 'en', '🇪🇸': 'es', '🇮🇹': 'it', '🇫🇷': 'fr'};
class Game extends StatefulWidget {

  final String language;

  const Game({super.key, required this.language});

  @override
  State<Game> createState() => GameState();
}

class GameState extends State<Game> {

  GameState();
  String? solution;
  List<String> wordsPool = [];
  List<String>? words;
  String goodLetters = "";
  String badLetters = "";
  int counter = 0;
  String state = "playing";
  Color currentWordColor = Colors.white;
  late Future<String> _wordFuture;

  @override
  void initState() {
    super.initState();
    _wordFuture = getWord();
  }

  Future<String> getWord() async {
    print("Words pool: $wordsPool");
    if(wordsPool.isNotEmpty) {
      String word = wordsPool[0];
      setState(() { wordsPool.removeAt(0); });
      return word;
    }
    String langCode = languageCodes[widget.language] ?? widget.language;
    String url = "https://random-word-api.herokuapp.com/word?lang=$langCode&length=5&number=10&diff=3";
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data is List && data.isNotEmpty) {
          setState(() { wordsPool = data.map((value) => value.toString()).toList(); });
          return getWord();
        }
      }
      throw Exception('Failed to fetch word');
    } catch (e) {
      print('API error: $e');
    }
    return "hello";
  }

  Future<bool> validateWord(String word) async {
    String langCode = languageCodes[widget.language] ?? widget.language;
    String url = "https://freedictionaryapi.com/api/v1/entries/$langCode/$word";
    try {
      setState(() { currentWordColor = Color.fromARGB(255, 167, 167, 167); });
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data != null && data.entries != null && data.entries.isNotEmpty) {
          setState(() { currentWordColor = Colors.white; });
          return true;
        }
      }
      throw Exception('Failed to validate word');
    } catch (e) {
      print('API error: $e');
    }
    setState(() { currentWordColor = Colors.red; });
    Future.delayed(const Duration(milliseconds: 300), () {
      setState(() { currentWordColor = Colors.white; });
    });
    return false;
  }

  Future<void> restartGame() async {
    final newSolution = await getWord();
    setState(() {
      solution = newSolution;
      words = getEmptyWords(solution!);
      goodLetters = "";
      badLetters = "";
      state = "playing";
      counter = 0;
      _wordFuture = Future.value(newSolution);
    });
  }

  void onEnter() async {
    if (solution == null || words == null) return;
    if(counter == words!.length || state != "playing") {
      return;
    }
    String currentWord = words![counter];
    if(currentWord.length != solution!.length || currentWord.contains(' ')) {
      return;
    }
    if(currentWord != solution && ! await validateWord( currentWord)) {
      return;
    }
    setState(() {
      counter++;
      if(currentWord == solution) {
        setState(() { state = "won"; });
      }
      else if(counter == words!.length) {
        setState(() { state = "lost"; });
      }
    });
    currentWord.split('').forEach((letter) {
      if(solution!.contains(letter) && !goodLetters.contains(letter)) {
        setState(() { goodLetters += letter; });
      } else if(!solution!.contains(letter) && !badLetters.contains(letter)) {
        setState(() { badLetters += letter; });
      }
    });
  }

  void onBackspace() {
    if (words == null) return;
    if(counter == words!.length || state != "playing") {
      return;
    }
    int lastLetterIndex = words![counter].indexOf(' ') - 1;
    if(lastLetterIndex == -1) {
      return;
    }
    if(lastLetterIndex == -2) {
      lastLetterIndex = words![counter].length - 1;
    }
    setState(() {
      words![counter] = words![counter].replaceRange(lastLetterIndex, lastLetterIndex + 1, ' ');
    });
  }

  void updateLetter(String letter) {
    if (words == null) return;
    if(counter == words!.length || state != "playing") {
      return;
    }
    int letterIndex = words![counter].indexOf(' ');
    if(letterIndex == -1) {
      return;
    }
    setState(() {
      words![counter] = words![counter].replaceFirst(' ', letter);
    });
  }

  void onTap(String letter) {
    if(letter == '➤') {
      onEnter();
    } else if(letter == '⌫') {
      onBackspace();
    } else {
      updateLetter(letter);
    }
  }

  void giveHint(BuildContext ctx) {
    if (solution == null) return;
    final remaining = solution!.split('').toSet().difference(goodLetters.split('').toSet());
    if (remaining.isEmpty) {
      ScaffoldMessenger.of(ctx).showSnackBar(
        const SnackBar(content: Text('No more hints available!'), duration: Duration(seconds: 2)),
      );
      return;
    }
    final letter = (remaining.toList()..shuffle()).first;
    setState(() {
      goodLetters += letter;
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String>(
      future: _wordFuture,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        if (solution != snapshot.data) {
          solution = snapshot.data!;
          words = getEmptyWords(solution!);
        }
        return SizedBox.expand(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              WordsRow(words: words ?? [], solution: solution ?? '', counter: counter, currentWordColor: currentWordColor),
              const Spacer(),
              state == "playing"
                ? Keyboard(
                    goodLetters: goodLetters,
                    badLetters: badLetters,
                    complete: words != null && counter < words!.length && !words![counter].contains(' '),
                    onTap: onTap,
                  )
                : EndGame(
                    state: state,
                    solution: solution ?? '',
                    onRestart: restartGame,
                  ),
            ],
          ),
        );
      },
    );
  }
}
