import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'chojin_model.dart';
import 'chojin_list.dart';
import 'new_chojin_form.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My fav Chojin',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(brightness: Brightness.dark),
      home: const MyHomePage(title: 'My fav Chojin'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  final String title;
  const MyHomePage({super.key, required this.title});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  static const gold = Color(0xFFF5E6A8);

  // Llista de personatges
  final List<Chojin> chojins = [
    Chojin('Suguru'),
    Chojin('Terryman'),
    Chojin('Robin Mask'),
    Chojin('Warsman'),
    Chojin('Ramenman'),
    Chojin('Brocken Jr.'),
    Chojin('Buffaloman'),
    Chojin('Springman'),
    Chojin('SteCasse King'),
    Chojin('The Mountain'),
    Chojin('Atlantis'),
    Chojin('Black Hole'),
    Chojin('Mister Khamen'),
    Chojin('Ashuraman'),
    Chojin('Sunshine'),
    Chojin('The Ninja'),
    Chojin('Planetman'),
    Chojin('Junkman'),
    Chojin('Sneagator'),
    Chojin('Neptuneman'),
    Chojin('Big the Budo'),
    Chojin('Justiceman'),
    Chojin('Silverman'),
    Chojin('Akuma Shougun'),
  ];

  // Faction triada al filtre (null = totes)
  String? _selectedFaction;

  // Llista que es mostra segons el filtre
  List<Chojin> get _visibleChojins => _selectedFaction == null
      ? chojins
      : chojins.where((c) => c.levelChojin == _selectedFaction).toList();

  @override
  void initState() {
    super.initState();
    // Carreguem la faction de tots, perquè el filtre la necessita
    for (final c in chojins) {
      _loadFaction(c);
    }
  }

  // Demana les dades a l'API i redibuixa quan arriben
  Future<void> _loadFaction(Chojin c) async {
    await c.getImageUrl();
    if (mounted) setState(() {});
  }

  // Obre el formulari i afegeix el personatge nou
  Future<void> _showNewChojinForm() async {
    final newChojin = await Navigator.of(context).push<Chojin>(
      MaterialPageRoute(builder: (_) => const AddChojinFormPage()),
    );
    if (newChojin == null) return; // l'usuari ha tirat enrere
    setState(() => chojins.add(newChojin));
    _loadFaction(newChojin);
  }

  // Un xip del filtre (faction == null és "Totes")
  Widget _chip(String label, String? faction) {
    final selected = _selectedFaction == faction;

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: () {
          setState(() => _selectedFaction = faction);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 10,
          ),
          decoration: BoxDecoration(
            color: selected ? gold : const Color(0xFF1B1B1B),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: selected ? gold : Colors.white24,
              width: 1,
            ),
          ),
          child: Text(
            label.toUpperCase(),
            maxLines: 1,
            softWrap: false,
            style: GoogleFonts.montserrat(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
              color: selected ? Colors.black : Colors.white70,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: Text(
          widget.title.toUpperCase(),
          style: GoogleFonts.oswald(letterSpacing: 2, color: gold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF1B1B1B),
        foregroundColor: gold,
        actions: [
          IconButton(icon: const Icon(Icons.add), onPressed: _showNewChojinForm),
        ],
      ),
      body: Column(
        children: [
          // Filtre horitzontal
          SizedBox(
            height: 56,
            child: ListView(
              scrollDirection: Axis.horizontal,
              shrinkWrap: true,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              children: [
                _chip('All', null),
                for (final f in Chojin.factions) _chip(f, f),
              ],
            ),
          ),
          // Llista de cartes
          Expanded(child: ChojinList(_visibleChojins)),
        ],
      ),
    );
  }
}