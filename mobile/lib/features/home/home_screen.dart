
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ReadSphere',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Un monde d’histoires à découvrir',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.notifications_none),
              ),
            ],
          ),
          const SizedBox(height: 28),

          const Text(
            'Catégories',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),

          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const [
              _CategoryChip(label: 'Livres'),
              _CategoryChip(label: 'Poésie'),
              _CategoryChip(label: 'Scripts'),
              _CategoryChip(label: 'Essais'),
              _CategoryChip(label: 'Comics'),
            ],
          ),

          const SizedBox(height: 28),

          const _SectionTitle(title: 'Récemment publiées'),
          const SizedBox(height: 12),
          const _WorkPlaceholder(),

          const SizedBox(height: 28),

          const _SectionTitle(title: 'Les plus populaires'),
          const SizedBox(height: 12),
          const _WorkPlaceholder(),

          const SizedBox(height: 28),

          const _SectionTitle(title: 'Pour vous'),
          const SizedBox(height: 12),
          const _WorkPlaceholder(),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;

  const _CategoryChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(label),
      backgroundColor: const Color(0xFFEAE2F7),
      side: BorderSide.none,
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}

class _WorkPlaceholder extends StatelessWidget {
  const _WorkPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Row(
        children: [
          Icon(
            Icons.menu_book_rounded,
            size: 42,
            color: Color(0xFF7056A8),
          ),
          SizedBox(width: 14),
          Expanded(
            child: Text(
              'Les œuvres apparaîtront ici.',
              style: TextStyle(color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}
