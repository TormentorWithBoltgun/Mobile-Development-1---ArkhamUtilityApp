import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // header
          const Text(
            'Arkham Utility App',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          // Kuvausteksti
          const Text(
                'Tämä on Flutter & Dart-lopputyö.\n\n'
                'Voit selata mytologiaa, tarkistaa enteet '
                'sekä muokata asetuksia alanavigaation tai valikon kautta.\n\n'
                'Applikaation teema suuntautunut vahvasti H. P. Lovecraftin Cosmic Horror.',
            style: TextStyle(fontSize: 16),
          ),

          const SizedBox(height: 24),

          // Kortit eri osioihin (visual only)
          Expanded(
            child: ListView(
              children: const [
                _HomeCard(
                  icon: Icons.quiz,
                  title: 'Mytologia',
                  description: 'Avaa mytologian ja tutustu H. P. Lovecraftin luomaan mytologiaan.',
                ),
                _HomeCard(
                  icon: Icons.cloud,
                  title: 'Enteet',
                  description: 'Katso tämänhetkiset enteet valituista sijainneista.',
                ),
                _HomeCard(
                  icon: Icons.settings,
                  title: 'Asetukset',
                  description: 'Muokkaa sovelluksen asetuksia Light mode -> Dark mode.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

//yksittäinen kortti

class _HomeCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _HomeCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF0f1f1a),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Color(0xFF1b5e4a)),
      ),
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, size: 32, color: const Color(0xFF3aa37a)),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFcde8d5)),
        ),
        subtitle: Text(
          description,
          style: const TextStyle(color: Color(0xFFcde8d5)),
        ),
      ),
    );
  }
}
