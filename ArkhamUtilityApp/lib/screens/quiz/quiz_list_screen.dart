import 'package:flutter/material.dart';
import 'question_detail_screen.dart';

class QuizListScreen extends StatelessWidget {
  const QuizListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> questions = [
      {
        'q': 'Kuka kirjoitti Cthulhu-mytologiaan liittyvät tarinat?',
        'a': 'H. P. Lovecraft.'
      },
      {
        'q': 'Mikä on Cthulhu?',
        'a': 'Muinaisen kosmisen kauhun jumalolento Lovecraftin tarinoissa.'
      },
      {
        'q': 'Missä Cthulhun kerrotaan nukkuvan?',
        'a': 'Vedenalaisessa R’lyehin kaupungissa.'
      },
      {
        'q': 'Mikä on Necronomicon?',
        'a': 'Kuvitteellinen kielletty kirja Lovecraftin mytologiassa.'
      },
      {
        'q': 'Mikä teema on tyypillinen Lovecraftin kauhussa?',
        'a': 'Kosminen merkityksettömyys ja ihmisen pienuus universumissa.'
      },
      {
        'q': 'Kuka on Azathoth?',
        'a': 'Kaaoksen ydin ja sokea idiotijumala.'
      },
      {
        'q': 'Mitä tarkoittaa sana "eldritch"?',
        'a': 'Outo, yliluonnollinen tai pelottavan vieras.'
      },
      {
        'q': 'Mikä kaupunki esiintyy usein Lovecraftin tarinoissa?',
        'a': 'Arkham.'
      },
      {
        'q': 'Mikä on Yog-Sothoth?',
        'a': 'Kosminen olento, joka on yhtä aikaa kaikkialla ajassa ja tilassa.'
      },
      {
        'q': 'Mikä tunne kuvaa parhaiten Lovecraftin kauhua?',
        'a': 'Selittämätön kosminen pelko.'
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: questions.length,
      itemBuilder: (context, index) {
        final question = questions[index];
        return Card(
          color: const Color(0xFF0f1f1a),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: Color(0xFF1b5e4a)),
          ),
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            title: Text(
              question['q']!,
              style: const TextStyle(color: Color(0xFFcde8d5)),
            ),
            trailing: const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Color(0xFFcde8d5),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => QuizDetailScreen(
                    question: question['q']!,
                    answer: question['a']!,
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
