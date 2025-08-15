import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const KidsLearningApp());
}

class KidsLearningApp extends StatelessWidget {
  const KidsLearningApp({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = ColorScheme.fromSeed(seedColor: const Color(0xFF7C4DFF));
    return MaterialApp(
      title: 'ABC & 123 Kids',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: scheme,
        textTheme: GoogleFonts.fredokaTextTheme(),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ABC & 123 Kids'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _BigChoiceButton(
              label: 'Learn ABC',
              icon: Icons.abc,
              colors: const [Color(0xFF7C4DFF), Color(0xFF64B5F6)],
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AlphabetScreen()),
              ),
            ),
            const SizedBox(height: 24),
            _BigChoiceButton(
              label: 'Learn 123',
              icon: Icons.onetwothree,
              colors: const [Color(0xFFFF8A65), Color(0xFFFFD54F)],
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NumbersScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BigChoiceButton extends StatelessWidget {
  const _BigChoiceButton({
    required this.label,
    required this.icon,
    required this.onTap,
    required this.colors,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(28),
      onTap: onTap,
      child: Ink(
        height: 120,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          gradient: LinearGradient(colors: colors, begin: Alignment.topLeft, end: Alignment.bottomRight),
          boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 18, offset: Offset(0, 8))],
        ),
        child: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 42, color: Colors.white),
              const SizedBox(width: 12),
              Text(label, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: Colors.white)),
            ],
          ),
        ),
      ),
    );
  }
}

mixin TtsHelper<T extends StatefulWidget> on State<T> {
  final FlutterTts _tts = FlutterTts();
  bool _ready = false;

  Future<void> _ensureReady() async {
    if (_ready) return;
    try {
      await _tts.setLanguage("en-US");
      await _tts.setSpeechRate(0.45);
      await _tts.setPitch(1.0);
    } catch (_) {}
    _ready = true;
  }

  Future<void> speak(String text) async {
    await _ensureReady();
    await _tts.stop();
    await _tts.speak(text);
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }
}

class AlphabetScreen extends StatefulWidget {
  const AlphabetScreen({super.key});
  @override
  State<AlphabetScreen> createState() => _AlphabetScreenState();
}

class _AlphabetScreenState extends State<AlphabetScreen> with TtsHelper {
  final List<_Letter> _letters = const [
    _Letter('A', 'Apple'),
    _Letter('B', 'Ball'),
    _Letter('C', 'Cat'),
    _Letter('D', 'Dog'),
    _Letter('E', 'Elephant'),
    _Letter('F', 'Fish'),
    _Letter('G', 'Grapes'),
    _Letter('H', 'Hat'),
    _Letter('I', 'Ice cream'),
    _Letter('J', 'Juice'),
    _Letter('K', 'Kite'),
    _Letter('L', 'Lion'),
    _Letter('M', 'Moon'),
    _Letter('N', 'Nest'),
    _Letter('O', 'Orange'),
    _Letter('P', 'Panda'),
    _Letter('Q', 'Queen'),
    _Letter('R', 'Rainbow'),
    _Letter('S', 'Sun'),
    _Letter('T', 'Tiger'),
    _Letter('U', 'Umbrella'),
    _Letter('V', 'Violin'),
    _Letter('W', 'Whale'),
    _Letter('X', 'Xylophone'),
    _Letter('Y', 'Yoyo'),
    _Letter('Z', 'Zebra'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Learn ABC')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: _letters.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, crossAxisSpacing: 16, mainAxisSpacing: 16, childAspectRatio: 1.1),
          itemBuilder: (context, i) {
            final l = _letters[i];
            return _BouncyCard(
              gradient: _gradient(i),
              child: _AlphaTile(
                letter: l.letter,
                word: l.word,
                onTap: () => speak('${l.letter} for ${l.word}'),
              ),
            );
          },
        ),
      ),
    );
  }
}

class NumbersScreen extends StatefulWidget {
  const NumbersScreen({super.key});
  @override
  State<NumbersScreen> createState() => _NumbersScreenState();
}

class _NumbersScreenState extends State<NumbersScreen> with TtsHelper {
  final List<_NumberItem> _items = const [
    _NumberItem(1, 'One'),
    _NumberItem(2, 'Two'),
    _NumberItem(3, 'Three'),
    _NumberItem(4, 'Four'),
    _NumberItem(5, 'Five'),
    _NumberItem(6, 'Six'),
    _NumberItem(7, 'Seven'),
    _NumberItem(8, 'Eight'),
    _NumberItem(9, 'Nine'),
    _NumberItem(10, 'Ten'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Learn 123')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: _items.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, crossAxisSpacing: 16, mainAxisSpacing: 16, childAspectRatio: 1.1),
          itemBuilder: (context, i) {
            final n = _items[i];
            return _BouncyCard(
              gradient: _gradient(i + 7),
              child: _NumberTile(
                number: n.number,
                word: n.word,
                onTap: () => speak(n.word),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _BouncyCard extends StatefulWidget {
  const _BouncyCard({required this.child, required this.gradient});
  final Widget child;
  final Gradient gradient;

  @override
  State<_BouncyCard> createState() => _BouncyCardState();
}

class _BouncyCardState extends State<_BouncyCard> {
  double _scale = 1.0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _scale = .97),
      onTapUp: (_) => setState(() => _scale = 1),
      onTapCancel: () => setState(() => _scale = 1),
      child: AnimatedScale(
        scale: _scale,
        duration: const Duration(milliseconds: 120),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: widget.gradient,
            boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 18, offset: Offset(0, 8))],
          ),
          child: widget.child,
        ),
      ),
    );
  }
}

class _AlphaTile extends StatelessWidget {
  const _AlphaTile({required this.letter, required this.word, required this.onTap});
  final String letter;
  final String word;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final onPrimary = Theme.of(context).colorScheme.onPrimary;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(letter, style: TextStyle(fontSize: 64, fontWeight: FontWeight.w800, color: onPrimary)),
            const SizedBox(height: 6),
            Text('for $word',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, color: onPrimary.withOpacity(.95))),
          ],
        ),
      ),
    );
  }
}

class _NumberTile extends StatelessWidget {
  const _NumberTile({required this.number, required this.word, required this.onTap});
  final int number;
  final String word;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final onPrimary = Theme.of(context).colorScheme.onPrimary;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('$number', style: TextStyle(fontSize: 64, fontWeight: FontWeight.w900, color: onPrimary)),
            const SizedBox(height: 6),
            Text(word, style: TextStyle(fontSize: 20, color: onPrimary.withOpacity(.95))),
          ],
        ),
      ),
    );
  }
}

LinearGradient _gradient(int seed) {
  final pairs = [
    [const Color(0xFF7C4DFF), const Color(0xFF64B5F6)],
    [const Color(0xFFFF8A65), const Color(0xFFFFD54F)],
    [const Color(0xFF66BB6A), const Color(0xFF26C6DA)],
    [const Color(0xFFEF5350), const Color(0xFFFFA726)],
    [const Color(0xFFAB47BC), const Color(0xFF5C6BC0)],
  ];
  final p = pairs[seed % pairs.length];
  return LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: p);
}

class _Letter {
  final String letter;
  final String word;
  const _Letter(this.letter, this.word);
}

class _NumberItem {
  final int number;
  final String word;
  const _NumberItem(this.number, this.word);
}
