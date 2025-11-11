import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Record extends StatefulWidget {
  const Record({super.key});

  @override
  State<Record> createState() => _RecordState();
}

class _RecordState extends State<Record> {
  String selectedCategory = "Education";
  bool isPublic = true;
  int selectedOption = 0;

  @override
  Widget build(BuildContext context) {
    const accentColor = Color(0xFFFF8A00); 

    return Scaffold(
      body: Container(
        // 🇮🇳 Tricolor gradient background
        decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [
          Color.fromARGB(255, 253, 157, 61), // Saffron
          Color(0xFFFFFFFF), // White
          Color.fromARGB(255, 57, 157, 48), // Green
        ], begin: Alignment.topLeft, end: Alignment.bottomRight)),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ---------- App Bar ----------
                Row(
                  children: [
                    Text(
                      "Create Post",
                      style: GoogleFonts.poppins(
                        color: const Color(0xFF2E3A59),
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Spacer(),
                    Image.asset('assets/Voblogo.png', height: 50),
                  ],
                ),
                const SizedBox(height: 24),

                // ---------- Option Buttons ----------
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _optionButton(Icons.mic, "Speak", 0, accentColor),
                    _optionButton(Icons.edit, "Type", 1, accentColor),
                    _optionButton(Icons.upload_file, "Upload", 2, accentColor),
                  ],
                ),

                const SizedBox(height: 24),

                // ---------- Caption Field ----------
                _buildLabel("Caption"),
                const SizedBox(height: 6),
                _inputField("Add a caption (optional)"),

                const SizedBox(height: 20),

                // ---------- Category Dropdown ----------
                _buildLabel("Category"),
                const SizedBox(height: 6),
                DropdownButtonFormField<String>(
                  value: selectedCategory,
                  style:
                      GoogleFonts.poppins(fontSize: 14, color: Colors.black87),
                  decoration: _inputDecoration(),
                  items: [
                    "Education",
                    "Infrastructure & Transport",
                    "HealthCare",
                    "Agriculture & Rural Development",
                    "Disaster Management",
                    "Social Justice & Equality",
                    "Others"
                  ]
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (val) => setState(() => selectedCategory = val!),
                ),

                const SizedBox(height: 20),

                // ---------- Location Field ----------
                _buildLabel("Location"),
                const SizedBox(height: 6),
                TextField(
                  decoration: _inputDecoration().copyWith(
                    hintText: "Auto-detect or enter manually",
                    prefixIcon: const Icon(Icons.my_location_outlined),
                  ),
                ),

                const SizedBox(height: 20),

                // ---------- Public Switch ----------
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    "Post as Public",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  value: isPublic,
                  onChanged: (val) => setState(() => isPublic = val),
                  activeColor: accentColor,
                ),

                const SizedBox(height: 30),

                // ---------- Publish Button ----------
                SizedBox(
                  width: double.infinity,
                  height: 46,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: accentColor,
                      elevation: 5,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Text(
                      "Publish",
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ---------- Components ----------

  Widget _optionButton(IconData icon, String label, int index, Color accent) {
    bool isSelected = selectedOption == index;
    return GestureDetector(
      onTap: () => setState(() => selectedOption = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 95,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: isSelected ? accent : Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 28,
              color: isSelected ? Colors.white : Colors.black87,
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: GoogleFonts.poppins(
                color: isSelected ? Colors.white : Colors.black87,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration() => InputDecoration(
        filled: true,
        fillColor: Colors.white,
        hintStyle: GoogleFonts.poppins(color: Colors.grey, fontSize: 14),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: Color(0xFFFF8A00),
            width: 1.2,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: Color(0xFFFF8A00),
            width: 1.2,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: Color(0xFFFF6600),
            width: 1.6,
          ),
        ),
      );

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: GoogleFonts.poppins(
        fontWeight: FontWeight.w600,
        color: Colors.black,
      ),
    );
  }

  Widget _inputField(String hint) {
    return TextField(
      decoration: _inputDecoration().copyWith(hintText: hint),
    );
  }
}
