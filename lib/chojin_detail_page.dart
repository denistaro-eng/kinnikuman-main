import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'chojin_model.dart';
import 'chojin_card.dart' show factionColor; // reutilitzem els colors

class ChojinDetailPage extends StatefulWidget {
  final Chojin chojin;
  const ChojinDetailPage(this.chojin, {super.key});

  @override
  State<ChojinDetailPage> createState() => _ChojinDetailPageState();
}

class _ChojinDetailPageState extends State<ChojinDetailPage> {
  late double _sliderValue = widget.chojin.rating.toDouble();

  // Guarda la puntuació (el mateix objecte que té la llista del main)
  void _submitRating() {
    if (_sliderValue < 5) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Error!'),
          content: const Text("Come on! They're good!"),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Try Again'),
            ),
          ],
        ),
      );
    } else {
      setState(() => widget.chojin.rating = _sliderValue.toInt());
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Rating saved!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final chojin = widget.chojin;
    final color = factionColor(chojin.levelChojin);
    const gold = Color(0xFFF5E6A8);

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1B1B1B),
        foregroundColor: gold,
        title: Text(
          chojin.name.toUpperCase(),
          style: GoogleFonts.oswald(letterSpacing: 1.5),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          // Retrat amb el mateix marc que la carta
          Center(
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [gold, color, const Color(0xFF8A6D1F)],
                ),
                boxShadow: const [
                  BoxShadow(color: Colors.black54, blurRadius: 14, offset: Offset(0, 6)),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: SizedBox(
                  width: 220,
                  height: 320,
                  child: chojin.imageUrl == null
                      ? const Icon(Icons.person, size: 80, color: Colors.white24)
                      : Image.network(
                    chojin.imageUrl!,
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Faction, nom i puntuació
          Text(
            chojin.levelChojin?.toUpperCase() ?? '',
            textAlign: TextAlign.center,
            style: GoogleFonts.montserrat(
                color: color, fontSize: 20, fontWeight: FontWeight.bold, letterSpacing: 2),
          ),
          Text(
            chojin.name.toUpperCase(),
            textAlign: TextAlign.center,
            style: GoogleFonts.oswald(color: Colors.white, fontSize: 36),
          ),
          Text(
            '★ ${chojin.rating}/10',
            textAlign: TextAlign.center,
            style: GoogleFonts.oswald(color: gold, fontSize: 26),
          ),
          const SizedBox(height: 24),

          // Slider + valor
          Row(
            children: [
              Expanded(
                child: Slider(
                  activeColor: color,
                  min: 0,
                  max: 10,
                  divisions: 10, // només valors enters
                  value: _sliderValue,
                  onChanged: (v) => setState(() => _sliderValue = v),
                ),
              ),
              Text(
                '${_sliderValue.toInt()}',
                style: GoogleFonts.oswald(color: Colors.white, fontSize: 28),
              ),
            ],
          ),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: gold,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            onPressed: _submitRating,
            child: Text('SUBMIT', style: GoogleFonts.oswald(fontSize: 16, letterSpacing: 2)),
          ),
        ],
      ),
    );
  }
}