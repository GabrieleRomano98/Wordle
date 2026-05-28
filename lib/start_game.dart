import 'package:flutter/material.dart';

class StartGame extends StatefulWidget {
  final void Function(String) startGame;
  const StartGame({super.key, required this.startGame});

  @override
  State<StartGame> createState() => _StartGameState();
}

class _StartGameState extends State<StartGame> {
  String _selectedLanguage = '🇬🇧';
  final List<String> _languages = ['🇬🇧', '🇪🇸', '🇮🇹', '🇫🇷'];

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('Language', style: TextStyle(fontSize: 24)),
        DropdownButton<String>(
          value: _selectedLanguage,
          items: _languages.map((lang) => DropdownMenuItem(
            value: lang,
            child: Text(lang),
          )).toList(),
          onChanged: (value) {
            if (value != null) {
              setState(() {
                _selectedLanguage = value;
              });
            }
          },
        ),
        const SizedBox(height: 24),
        SizedBox(
          child: ElevatedButton(
            onPressed: () => widget.startGame(_selectedLanguage),
            child: const Text('Start Game', style: TextStyle(fontSize: 32)),
          ),
        ),
      ],
    );
  }
}
