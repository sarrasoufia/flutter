
import 'package:flutter/material.dart';

enum ReaderContentType {
  text,
  pdf,
}

class ReaderScreen extends StatefulWidget {
  final String title;
  final String author;
  final ReaderContentType contentType;
  final List<String> textPages;

  const ReaderScreen({
    super.key,
    required this.title,
    required this.author,
    this.contentType = ReaderContentType.text,
    this.textPages = const [
      'Au cœur d’une forêt ancienne, là où les rayons du soleil traversaient les branches, se trouvait un petit village entouré de mystères.\n\nChaque matin, les habitants racontaient des histoires sur les secrets cachés derrière les grands arbres. Pourtant, personne n’avait jamais osé s’aventurer au-delà du vieux sentier.\n\nUn jour, une jeune exploratrice décida de découvrir ce qui se cachait au fond de cette forêt...',
      'La jeune exploratrice prépara son sac et prit le chemin qui menait vers les grands arbres. Le silence de la forêt était impressionnant.\n\nAprès quelques minutes de marche, elle remarqua un étrange symbole gravé sur un vieux tronc.',
      'Elle s’approcha doucement du symbole. Une petite lumière semblait briller entre les racines. Elle comprit alors que son aventure ne faisait que commencer.',
    ],
  });

  @override
  State<ReaderScreen> createState() => _ReaderScreenState();
}

class _ReaderScreenState extends State<ReaderScreen> {
  int _currentPage = 0;
  double _fontSize = 17;
  bool _isNightMode = false;
  bool _isBookmarked = false;

  int get _totalPages => widget.textPages.length;

  void _nextPage() {
    if (_currentPage < _totalPages - 1) {
      setState(() {
        _currentPage++;
      });
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      setState(() {
        _currentPage--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final backgroundColor = _isNightMode
        ? const Color(0xFF211E29)
        : const Color(0xFFFAF8FC);

    final textColor = _isNightMode
        ? const Color(0xFFECE8F2)
        : const Color(0xFF292333);

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        foregroundColor: textColor,
        title: Text(
          widget.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 17),
        ),
        actions: [
          IconButton(
            tooltip: 'Marque-page',
            onPressed: () {
              setState(() {
                _isBookmarked = !_isBookmarked;
              });

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    _isBookmarked
                        ? 'Marque-page ajouté'
                        : 'Marque-page retiré',
                  ),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            icon: Icon(
              _isBookmarked
                  ? Icons.bookmark
                  : Icons.bookmark_border_rounded,
              color: const Color(0xFF7056A8),
            ),
          ),
          IconButton(
            tooltip: 'Mode nuit',
            onPressed: () {
              setState(() {
                _isNightMode = !_isNightMode;
              });
            },
            icon: Icon(
              _isNightMode
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildWorkInformation(textColor),
          Expanded(
            child: widget.contentType == ReaderContentType.text
                ? _buildTextPage(textColor)
                : _buildPdfPlaceholder(textColor),
          ),
          if (widget.contentType == ReaderContentType.text)
            _buildReadingControls(textColor),
        ],
      ),
    );
  }

  Widget _buildWorkInformation(Color textColor) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 8, 22, 14),
      child: Row(
        children: [
          const Icon(
            Icons.menu_book_rounded,
            color: Color(0xFF7056A8),
            size: 19,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              '${widget.author} · Lecture',
              style: TextStyle(
                color: textColor.withValues(alpha: 0.65),
                fontSize: 12,
              ),
            ),
          ),
          Text(
            '${_currentPage + 1} / $_totalPages',
            style: TextStyle(
              color: textColor.withValues(alpha: 0.65),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextPage(Color textColor) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(25, 20, 25, 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Chapitre 1',
            style: TextStyle(
              color: const Color(0xFF9A83C7),
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            _currentPage == 0
                ? 'Le début de l’aventure'
                : 'La suite de l’histoire',
            style: TextStyle(
              color: textColor,
              fontSize: 24,
              fontWeight: FontWeight.bold,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 25),
          Text(
            widget.textPages[_currentPage],
            style: TextStyle(
              color: textColor,
              fontSize: _fontSize,
              height: 1.9,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPdfPlaceholder(Color textColor) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.picture_as_pdf_rounded,
              color: Color(0xFF7056A8),
              size: 75,
            ),
            const SizedBox(height: 18),
            Text(
              'Lecteur PDF',
              style: TextStyle(
                color: textColor,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'La zone d’affichage du document PDF sera intégrée ici. '
              'Elle permettra de consulter les pages du fichier.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: textColor.withValues(alpha: 0.65),
                height: 1.6,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReadingControls(Color textColor) {
    final progress = (_currentPage + 1) / _totalPages;

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 18),
      decoration: BoxDecoration(
        color: _isNightMode
            ? const Color(0xFF2C2736)
            : Colors.white,
        border: Border(
          top: BorderSide(
            color: textColor.withValues(alpha: 0.08),
          ),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                '${(progress * 100).round()} % lu',
                style: TextStyle(
                  color: textColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              IconButton(
                tooltip: 'Diminuer la taille du texte',
                onPressed: _fontSize > 13
                    ? () {
                        setState(() {
                          _fontSize--;
                        });
                      }
                    : null,
                icon: const Icon(Icons.remove),
              ),
              Text(
                'A',
                style: TextStyle(
                  color: textColor,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                tooltip: 'Augmenter la taille du texte',
                onPressed: _fontSize < 25
                    ? () {
                        setState(() {
                          _fontSize++;
                        });
                      }
                    : null,
                icon: const Icon(Icons.add),
              ),
            ],
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 5,
              backgroundColor: const Color(0xFFEAE2F7),
              valueColor: const AlwaysStoppedAnimation(
                Color(0xFF7056A8),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton.icon(
                onPressed: _currentPage > 0 ? _previousPage : null,
                icon: const Icon(Icons.chevron_left),
                label: const Text('Précédent'),
              ),
              Text(
                'Page ${_currentPage + 1}',
                style: TextStyle(
                  color: textColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
              TextButton.icon(
                onPressed: _currentPage < _totalPages - 1
                    ? _nextPage
                    : null,
                icon: const Icon(Icons.chevron_right),
                label: const Text('Suivant'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
