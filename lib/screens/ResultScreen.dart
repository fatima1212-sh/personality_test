import 'package:flutter/material.dart';
import '../models/personality.dart';

class ResultScreen extends StatelessWidget {
  final Personality personality;
  final VoidCallback onRestart;

  const ResultScreen({
    super.key,
    required this.personality,
    required this.onRestart,
  });

  String getMessage() {
    return {
      Personality.feeler:
          "You are a Feeler – Empathetic, warm, and guided by emotion.",
      Personality.thinker:
          "You are a Thinker – Logical, curious, and focused on ideas.",
      Personality.planner:
          "You are a Planner – Organized, strategic, and goal-oriented.",
      Personality.adventurer:
          "You are an Adventurer – Spontaneous, bold, and always exploring.",
    }[personality]!;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(getMessage(),
                textAlign: TextAlign.center, style: TextStyle(fontSize: 24)),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: onRestart,
              child: Text("Restart Test"),
            )
          ],
        ),
      ),
    );
  }
}
