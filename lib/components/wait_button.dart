import 'package:flutter/material.dart';

class WaitingButton extends StatefulWidget {
  final Future<void> Function() onClick;
  final String label;
  final ButtonStyle? style;
  const WaitingButton({super.key, required this.onClick, required this.label, this.style});

  @override
  State<WaitingButton> createState() => _WaitingButtonState();
}

class _WaitingButtonState extends State<WaitingButton> {
  bool waiting = false;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: widget.style,
      onPressed: waiting ? null : () async {
        setState(() {
          waiting = true;
        });
        await widget.onClick();
        setState(() {
          waiting = false;
        });
      },
      child: waiting ? CircularProgressIndicator() : Text(widget.label),
    );
  }
}