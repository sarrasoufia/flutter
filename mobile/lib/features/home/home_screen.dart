
/*import 'package:flutter/material.dart';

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
}*/

import 'package:flutter/material.dart';
import '../works/work_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const List<_Work> recentWorks = [
    _Work(
      title: 'Les secrets de la forêt',
      author: 'Lina Martin',
      type: 'Livre',
      rating: '4.8',
      icon: Icons.forest_rounded,
      color: Color(0xFF496B58),
      secondaryColor: Color(0xFF9AB69A),
    ),
    _Work(
      title: 'Au-delà des étoiles',
      author: 'Adam Ben Salem',
      type: 'Science-fiction',
      rating: '4.9',
      icon: Icons.auto_awesome,
      color: Color(0xFF35466F),
      secondaryColor: Color(0xFF8796C8),
    ),
    _Work(
      title: 'Fragments de vie',
      author: 'Maya Laurent',
      type: 'Poème',
      rating: '4.6',
      icon: Icons.spa_rounded,
      color: Color(0xFF9C6279),
      secondaryColor: Color(0xFFE5AFC0),
    ),
  ];

  static const List<_Work> popularWorks = [
    _Work(
      title: 'Le dernier voyage',
      author: 'Nour Haddad',
      type: 'Livre',
      rating: '5.0',
      icon: Icons.directions_boat_rounded,
      color: Color(0xFF526D83),
      secondaryColor: Color(0xFFB0C7D6),
    ),
    _Work(
      title: 'Légendes oubliées',
      author: 'Yasmine Ali',
      type: 'Conte',
      rating: '4.9',
      icon: Icons.auto_stories_rounded,
      color: Color(0xFF8B6344),
      secondaryColor: Color(0xFFD8B68A),
    ),
    _Work(
      title: 'Un autre demain',
      author: 'Sami K.',
      type: 'Script',
      rating: '4.7',
      icon: Icons.theater_comedy_rounded,
      color: Color(0xFF65518A),
      secondaryColor: Color(0xFFB5A1D5),
    ),
  ];

  static const List<_Work> recommendedWorks = [
    _Work(
      title: 'Le jardin des souvenirs',
      author: 'Amira Ben Ali',
      type: 'Livre',
      rating: '4.8',
      icon: Icons.local_florist_rounded,
      color: Color(0xFF597B65),
      secondaryColor: Color(0xFFA7C7A8),
    ),
    _Work(
      title: 'Pensées en liberté',
      author: 'Youssef R.',
      type: 'Essai',
      rating: '4.5',
      icon: Icons.lightbulb_outline_rounded,
      color: Color(0xFF8B7048),
      secondaryColor: Color(0xFFD9C394),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.only(bottom: 28),
        children: [
          _buildHeader(),
          _buildSearchBar(),
          _buildCategories(),
          _buildDiscoveryBanner(),
          _buildWorkSection(
            title: 'Récemment publiées',
            subtitle: 'Les dernières créations de la communauté',
            works: recentWorks,
          ),
          _buildWorkSection(
            title: 'Les plus populaires',
            subtitle: 'Les œuvres que les lecteurs apprécient',
            works: popularWorks,
          ),
          _buildRecommendedSection(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
      child: Row(
        children: [
          Container(
            width: 45,
            height: 45,
            decoration: BoxDecoration(
              color: const Color(0xFFEAE2F7),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.auto_stories_rounded,
              color: Color(0xFF7056A8),
              size: 27,
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'ReadSphere',
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF292333),
                  ),
                ),
                Text(
                  'Un monde d’histoires à découvrir',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.notifications_none_rounded,
              size: 27,
            ),
            color: const Color(0xFF292333),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFEAE6EF)),
        ),
        child: const TextField(
          decoration: InputDecoration(
            hintText: 'Rechercher une œuvre, un auteur...',
            hintStyle: TextStyle(fontSize: 13, color: Colors.grey),
            prefixIcon: Icon(
              Icons.search_rounded,
              color: Color(0xFF7056A8),
            ),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(vertical: 15),
          ),
        ),
      ),
    );
  }

  Widget _buildCategories() {
    const categories = [
      ('Livres', Icons.menu_book_rounded),
      ('Poèmes', Icons.edit_note_rounded),
      ('Scripts', Icons.theater_comedy_rounded),
      ('Essais', Icons.lightbulb_outline_rounded),
      ('Comics', Icons.auto_awesome_mosaic_rounded),
    ];

    return Padding(
      padding: const EdgeInsets.only(top: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SectionHeader(
            title: 'Explorer',
            subtitle: 'Découvre les différents univers',
          ),
          const SizedBox(height: 14),
          SizedBox(
            height: 91,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final category = categories[index];

                return Container(
                  width: 82,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: const Color(0xFFEAE6EF),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        category.$2,
                        color: const Color(0xFF7056A8),
                        size: 25,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        category.$1,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDiscoveryBanner() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 8),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Color(0xFF7056A8),
              Color(0xFF9A83C7),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          children: [
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Ton prochain coup de cœur t’attend !',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Explore des créations et découvre de nouveaux auteurs.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            const Icon(
              Icons.auto_stories_rounded,
              color: Colors.white,
              size: 55,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWorkSection({
    required String title,
    required String subtitle,
    required List<_Work> works,
  }) {
    return Padding(
      padding: const EdgeInsets.only(top: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionHeader(
            title: title,
            subtitle: subtitle,
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 270,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: works.length,
              separatorBuilder: (_, __) => const SizedBox(width: 14),
              itemBuilder: (context, index) {
                return _WorkCard(work: works[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecommendedSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 30, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SectionHeader(
            title: 'Pour vous',
            subtitle: 'Quelques découvertes à ne pas manquer',
          ),
          const SizedBox(height: 16),
          ...recommendedWorks.map(
            (work) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _RecommendedWorkTile(work: work),
            ),
          ),
        ],
      ),
    );
  }
}

class _Work {
  final String title;
  final String author;
  final String type;
  final String rating;
  final IconData icon;
  final Color color;
  final Color secondaryColor;

  const _Work({
    required this.title,
    required this.author,
    required this.type,
    required this.rating,
    required this.icon,
    required this.color,
    required this.secondaryColor,
  });
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const _SectionHeader({
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF292333),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}

class _WorkCard extends StatelessWidget {
  final _Work work;

  const _WorkCard({required this.work});

  @override
  /*Widget build(BuildContext context) {
    return SizedBox(
      width: 155,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 175,
            width: 155,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [work.color, work.secondaryColor],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Stack(
              children: [
                Positioned(
                  right: 12,
                  top: 12,
                  child: Icon(
                    Icons.auto_awesome,
                    color: Colors.white.withValues(alpha: 0.65),
                    size: 20,
                  ),
                ),
                Center(
                  child: Icon(
                    work.icon,
                    color: Colors.white,
                    size: 58,
                  ),
                ),
                Positioned(
                  left: 10,
                  bottom: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.22),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      work.type,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 9),
          Text(
            work.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            work.author,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 11,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 5),
          Row(
            children: [
              const Icon(
                Icons.star_rounded,
                color: Color(0xFFFFB547),
                size: 16,
              ),
              const SizedBox(width: 3),
              Text(
                work.rating,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }*/
Widget build(BuildContext context) {
  return SizedBox(
    width: 155,
    child: GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => WorkDetailScreen(
              title: work.title,
              author: work.author,
              type: work.type,
              rating: work.rating,
              coverIcon: work.icon,
              coverColor: work.color,
              secondaryColor: work.secondaryColor,
            ),
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 175,
            width: 155,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [work.color, work.secondaryColor],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Stack(
              children: [
                Positioned(
                  right: 12,
                  top: 12,
                  child: Icon(
                    Icons.auto_awesome,
                    color: Colors.white.withValues(alpha: 0.65),
                    size: 20,
                  ),
                ),
                Center(
                  child: Icon(
                    work.icon,
                    color: Colors.white,
                    size: 58,
                  ),
                ),
                Positioned(
                  left: 10,
                  bottom: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.22),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      work.type,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 9),
          Text(
            work.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            work.author,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 11,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 5),
          Row(
            children: [
              const Icon(
                Icons.star_rounded,
                color: Color(0xFFFFB547),
                size: 16,
              ),
              const SizedBox(width: 3),
              Text(
                work.rating,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

}

class _RecommendedWorkTile extends StatelessWidget {
  final _Work work;

  const _RecommendedWorkTile({required this.work});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEAE6EF)),
      ),
      child: Row(
        children: [
          Container(
            width: 62,
            height: 76,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [work.color, work.secondaryColor],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              work.icon,
              color: Colors.white,
              size: 30,
            ),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  work.type,
                  style: const TextStyle(
                    fontSize: 10,
                    color: Color(0xFF7056A8),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  work.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  work.author,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    const Icon(
                      Icons.star_rounded,
                      color: Color(0xFFFFB547),
                      size: 15,
                    ),
                    const SizedBox(width: 3),
                    Text(
                      work.rating,
                      style: const TextStyle(fontSize: 11),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Icon(
            Icons.chevron_right_rounded,
            color: Colors.grey,
          ),
        ],
      ),
    );
  }
}

