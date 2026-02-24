import 'package:flutter/material.dart';

class QuizDetailScreen extends StatefulWidget {
  final String question;
  final String answer;

  const QuizDetailScreen({
    super.key,
    required this.question,
    required this.answer,
  });

  @override
  State<QuizDetailScreen> createState() => _QuizDetailScreenState();
}

class _QuizDetailScreenState extends State<QuizDetailScreen> {
  bool _showAnswer = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kysymys'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.question,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            if (_showAnswer)
              Text(
                widget.answer,
                style: const TextStyle(fontSize: 18),
              ),
            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1b5e4a),
                foregroundColor: const Color(0xFFd7f5e6),
              ),
              onPressed: () {
                setState(() {
                  _showAnswer = !_showAnswer;
                });
              },
              child: Text(_showAnswer ? 'Piilota vastaus' : 'Näytä vastaus'),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Takaisin'),
            ),
            const SizedBox(height: 48), // Lisätty nostamaan painikkeita
          ],
        ),
      ),
    );
  }
}
