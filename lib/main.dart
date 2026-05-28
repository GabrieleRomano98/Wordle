import 'package:flutter/material.dart';
import 'top_bar.dart';
import 'game_page.dart';
import 'start_game.dart';
void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  String language = "🇬🇧";
  final _navigatorKey = GlobalKey<NavigatorState>();

  void startGame(String language) {
    this.language = language;
    final gameKey = GlobalKey<GameState>();
    _navigatorKey.currentState!.push(
      MaterialPageRoute(builder: (ctx) => Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(56),
          child: TopBar(onHint: () => gameKey.currentState?.giveHint(ctx)),
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0).copyWith(bottom: 16),
            child: Game(key: gameKey, language: language),
          ),
        ),
      )),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: _navigatorKey,
      home: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(56),
          child: const TopBar(),
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0).copyWith(bottom: 16),
            child: Center(
              child: StartGame(startGame: startGame),
            ),
          ),
        ),
      ),
    );
  }
}
