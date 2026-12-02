import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'chojin_model.dart';

class AddChojinFormPage extends StatefulWidget {
  const AddChojinFormPage({super.key});

  @override
  State<AddChojinFormPage> createState() => _AddChojinFormPageState();
}

class _AddChojinFormPageState extends State<AddChojinFormPage> {
  final nameController = TextEditingController();

  // Si hi ha nom, tanca el formulari i torna el nou Chojin al main
  void _submit() {
    final name = nameController.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        backgroundColor: Colors.redAccent,
        content: Text('You forgot to insert the chojin name'),
      ));
    } else {
      Navigator.of(context).pop(Chojin(name));
    }
  }

  @override
  void dispose() {
    nameController.dispose(); // allibera el controller
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const gold = Color(0xFFF5E6A8);

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1B1B1B),
        foregroundColor: gold,
        title: Text('NEW CHOJIN', style: GoogleFonts.oswald(letterSpacing: 1.5)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              style: GoogleFonts.oswald(color: Colors.white, fontSize: 20),
              cursorColor: gold,
              textCapitalization: TextCapitalization.words,
              onSubmitted: (_) => _submit(), // Enter també envia
              decoration: InputDecoration(
                labelText: 'Chojin name',
                labelStyle: const TextStyle(color: gold),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.white38),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: gold, width: 2),
                ),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: gold,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: _submit,
                child: Text('SUBMIT CHOJIN',
                    style: GoogleFonts.oswald(fontSize: 16, letterSpacing: 2)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}