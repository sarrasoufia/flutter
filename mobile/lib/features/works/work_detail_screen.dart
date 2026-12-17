
import 'package:flutter/material.dart';
import '../reader/reader_screen.dart';

class WorkDetailScreen extends StatelessWidget {
  final String title;
  final String author;
  final String type;
  final String rating;
  final IconData coverIcon;
  final Color coverColor;
  final Color secondaryColor;

  const WorkDetailScreen({
    super.key,
    required this.title,
    required this.author,
    required this.type,
    required this.rating,
    required this.coverIcon,
    required this.coverColor,
    required this.secondaryColor,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF8FC),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFAF8FC),
        title: const Text('Détail de l’œuvre'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.bookmark_border_rounded),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 190,
                height: 255,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [coverColor, secondaryColor],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: coverColor.withValues(alpha: 0.25),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Icon(
                  coverIcon,
                  color: Colors.white,
                  size: 85,
                ),
              ),
            ),
            const SizedBox(height: 25),
            Center(
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF292333),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Center(
              child: Text(
                'Par $author',
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
            ),
            const SizedBox(height: 18),
            Center(
              child: Wrap(
                alignment: WrapAlignment.center,
                spacing: 10,
                runSpacing: 8,
                children: [
                  _InfoChip(
                    icon: Icons.menu_book_rounded,
                    label: type,
                  ),
                  _InfoChip(
                    icon: Icons.star_rounded,
                    label: rating,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              'Résumé',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Découvrez « $title », une création proposée par $author. '
              'Plongez dans cet univers et laissez-vous emporter par '
              'cette œuvre. Le résumé complet sera disponible lorsque '
              'les informations de l’œuvre seront enregistrées.',
              style: const TextStyle(
                fontSize: 14,
                height: 1.7,
                color: Color(0xFF655F6D),
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              'Informations',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            _InformationRow(
              icon: Icons.person_outline,
              label: 'Auteur',
              value: author,
            ),
            _InformationRow(
              icon: Icons.category_outlined,
              label: 'Type',
              value: type,
            ),
            _InformationRow(
              icon: Icons.star_outline_rounded,
              label: 'Note',
              value: '$rating / 5',
            ),
            const SizedBox(height: 28),
            /*SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton.icon(
                onPressed: null,
                icon: const Icon(Icons.menu_book_rounded),
                label: const Text('Lire l’œuvre'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF7056A8),
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: const Color(0xFF7056A8),
                  disabledForegroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ),*/

            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ReaderScreen(
                      title: title,
                      author: author,
                      contentType: ReaderContentType.text,
                    ),
                  ),
      );
    },
    icon: const Icon(Icons.menu_book_rounded),
    label: const Text('Lire l’œuvre'),
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFF7056A8),
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
    ),
  ),
),

          ],
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoChip({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 13,
        vertical: 9,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFEAE2F7),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: const Color(0xFF7056A8),
            size: 17,
          ),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFF7056A8),
            ),
          ),
        ],
      ),
    );
  }
}

class _InformationRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InformationRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: Row(
        children: [
          Icon(
            icon,
            color: const Color(0xFF7056A8),
            size: 21,
          ),
          const SizedBox(width: 12),
          Text(
            label,
            style: const TextStyle(color: Colors.grey),
          ),
          const Spacer(),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
