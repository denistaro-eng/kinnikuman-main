import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'chojin_model.dart';
import 'chojin_detail_page.dart';

// Color segons la faction
Color factionColor(String? faction) {
  switch (faction) {
    case 'Chojin':
      return const Color(0xFF1E88E5);
    case 'Seven Devil':
      return const Color(0xFFD32F2F);
    case 'Six Devil Knights':
      return const Color(0xFF7B1FA2);
    case 'Perfect':
      return const Color(0xFFF9A825);
    case 'Perfect Origin':
      return const Color(0xFF00897B);
    default:
      return Colors.blueGrey;
  }
}

class ChojinCard extends StatefulWidget {
  final Chojin chojin;
  const ChojinCard(this.chojin, {super.key});

  @override
  State<ChojinCard> createState() => _ChojinCardState();
}

class _ChojinCardState extends State<ChojinCard> {
  @override
  void initState() {
    super.initState();
    // Demana la imatge i redibuixa quan arribi
    widget.chojin.getImageUrl().then((_) {
      if (mounted) setState(() {});
    });
  }

  // Obre el detall i redibuixa en tornar (per veure la nova puntuació)
  Future<void> _openDetail() async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => ChojinDetailPage(widget.chojin)),
    );
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final chojin = widget.chojin;
    final color = factionColor(chojin.levelChojin);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(3), // gruix del marc
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        // El degradat és el marc: daurat clar -> color faction -> daurat fosc
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [const Color(0xFFF5E6A8), color, const Color(0xFF8A6D1F)],
        ),
        boxShadow: const [
          BoxShadow(color: Colors.black54, blurRadius: 10, offset: Offset(0, 4)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15), // retalla el contingut
        child: Material(
          color: const Color(0xFF1B1B1B), // fons de la carta
          child: InkWell(
            onTap: _openDetail,
            child: SizedBox(
              height: 160,
              child: Row(
                children: [
                  // Retrat: tota l'alçada, 110 d'ample
                  SizedBox(
                    width: 110,
                    child: chojin.imageUrl == null
                        ? const Icon(Icons.person, size: 48, color: Colors.white24)
                        : Image.network(
                      chojin.imageUrl!,
                      fit: BoxFit.cover,
                      alignment: Alignment.topCenter, // mostra la cara
                      height: double.infinity,
                    ),
                  ),
                  // Text
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            chojin.levelChojin?.toUpperCase() ?? '',
                            style: GoogleFonts.montserrat(
                                color: color, fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            chojin.name.toUpperCase(),
                            style: GoogleFonts.oswald(color: Colors.white, fontSize: 32),
                          ),
                          Text(
                            '★ ${chojin.rating}/10',
                            style: const TextStyle(color: Color(0xFFF5E6A8), fontSize: 20),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}