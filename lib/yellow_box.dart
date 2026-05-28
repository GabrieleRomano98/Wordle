import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

final List<String> alphabet = [ 'qwertyuiop', 'asdfghjkl', '➤zxcvbnm⌫' ];

class Keyboard extends StatefulWidget {
  final String goodLetters;
  final String badLetters;
  final bool complete;
  final Function(String) onTap;
  const Keyboard({
    super.key,
    required this.goodLetters,
    required this.badLetters,
    required this.complete,
    required this.onTap
  });

  @override
  State<Keyboard> createState() => _KeyboardState();
}

class _KeyboardState extends State<Keyboard> {

  final FocusNode _focusNode = FocusNode();

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  void handleKey(KeyEvent event) {
    if (event is KeyDownEvent) {
      final key = event.logicalKey;
      if (key == LogicalKeyboardKey.enter) {
        widget.onTap('➤');
      } else if (key == LogicalKeyboardKey.backspace) {
        widget.onTap('⌫');
      } else {
        final String? char = event.character;
        if (char != null && char.length == 1 && RegExp(r'^[a-zA-Z]$').hasMatch(char)) {
          widget.onTap(char.toLowerCase());
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return KeyboardListener(
      focusNode: _focusNode,
      autofocus: true,
      onKeyEvent: handleKey,
      child: Column(
        children: alphabet.map((row) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: row.split('').map((letter) {
              bool interactive = widget.complete || letter != '➤';
              return Flexible(
                child: Padding(
                  padding: const EdgeInsets.all(2.0),
                  child: _HoverableBox(
                    letter: letter,
                    isGood: widget.goodLetters.contains(letter),
                    isBad: widget.badLetters.contains(letter),
                    onTap: () => widget.onTap(letter),
                    interactive: interactive
                  )
                ),
              );
            }).toList(),
          );
        }).toList(),
      ),
    );
  }
}

class _HoverableBox extends StatefulWidget {
  final String letter;
  final bool interactive;
  final VoidCallback onTap;
  final bool isGood;
  final bool isBad;

  const _HoverableBox({
    required this.letter,
    required this.interactive,
    required this.onTap,
    required this.isGood,
    required this.isBad
  });

  @override
  State<_HoverableBox> createState() => _HoverableBoxState();
}

class _HoverableBoxState extends State<_HoverableBox> {
  bool _hovering = false;
  bool _tapped = false;

  void _handleTap() async {
    setState(() => _tapped = widget.interactive);
    widget.onTap();
    await Future.delayed(const Duration(milliseconds: 60));
    if (mounted) setState(() => _tapped = false);
  }

  @override
  Widget build(BuildContext context) {
    bool isEnterActive = widget.letter == '➤' && widget.interactive;
    Color baseColor = isEnterActive ? Colors.green :
                      widget.isGood ? Colors.yellow :
                      widget.isBad  ? Colors.grey.shade800 :
                                      Colors.grey.shade400;
    Color color = baseColor;
    if (_tapped) {
      color = Color.alphaBlend(Colors.black.withValues(alpha: 0.35), baseColor);
    } else if (_hovering) {
      color = Color.alphaBlend(Colors.black.withValues(alpha: 0.18), baseColor);
    }
    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = widget.interactive),
      onExit: (_) => setState(() => _hovering = false),
      cursor: widget.interactive ? SystemMouseCursors.click : MouseCursor.defer,
      child: InkWell(
        onTap: widget.interactive ? _handleTap : null,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: '➤⌫'.contains(widget.letter) ? 120 : 60,
            maxHeight: 60,
            minWidth: '➤⌫'.contains(widget.letter) ? 40 : 28,
            minHeight: 30,
          ),
          child: DecoratedBox(
            decoration: BoxDecoration( color: color ),
            child: Center(
              child: Text(
                widget.letter,
                style: TextStyle(fontSize: 20, color: Colors.black),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
