import 'package:flutter/material.dart';

class TopBar extends StatelessWidget {
  final VoidCallback? onHint;
  const TopBar({super.key, this.onHint});
  
  AlertDialog BuildDialog(BuildContext ctx) {
    return AlertDialog(
    title: const Text('How to play'),
    content: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Guess the hidden word. It\'s a game of trial and error.'),
        const SizedBox(height: 16),
        Image.network(
          'https://i.postimg.cc/Qtyh0GnX/Screenshot-20260528-184829.jpg',
          height: 150,
          fit: BoxFit.contain,
        ),
        const SizedBox(height: 16),
        const Text(
          'When you enter a word\n'
          '⚫ → Wrong letter\n'
          '🟡 → Right letter, wrong place\n'
          '🟢 → Right letter, right place',
        ),
      ],
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.of(ctx).pop(),
        child: const Text('Got it!'),
      ),
    ],
  );
}

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.blue,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Wordle',
            style: TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
          Row(
            children: [
              MouseRegion(
                cursor: SystemMouseCursors.click,
                child: IconButton(
                  icon: const Icon(Icons.help_outline, color: Colors.white),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: BuildDialog
                    );
                  },
                  tooltip: 'Help',
                ),
              ),
              MouseRegion(
                cursor: SystemMouseCursors.click,
                child: IconButton(
                  icon: const Icon(Icons.lightbulb_outline, color: Colors.white),
                  onPressed: onHint,
                  tooltip: 'Idea',
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
