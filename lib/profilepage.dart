import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilepageState();
}

class _ProfilepageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    const accentColor = Color(0xFFFF8A00);
    return Scaffold(
      body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
                colors: [
                  Color.fromARGB(255, 253, 157, 61), // Saffron
            Color(0xFFFFFFFF), // White
            Color.fromARGB(255, 57, 157, 48), //green
          ], begin: Alignment.topLeft, end: Alignment.bottomRight),
          ),
          child: SafeArea(
            child: SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    //APP BAR
                    Row(
                      children: [
                        IconButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            icon: const Icon(Iconsax.arrow_left,
                                color: Colors.black)),
                        const Spacer(),
                        Text(
                          "Profile",
                          style: GoogleFonts.poppins(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF2E3A59),
                          ),
                        ),
                        const Spacer(),
                        const SizedBox(width: 40),
                      ],
                    ),
                    const SizedBox(height: 10),
                    //PROFILE IMAGE
                    Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        const CircleAvatar(
                          radius: 55,
                          backgroundImage:
                              AssetImage('assets/profile_logo.jpeg'),
                        ),
                        Container(
                          decoration: const BoxDecoration(
                            color: Color(0xFFFFF0E0),
                            shape: BoxShape.circle,
                          ),
                          padding: const EdgeInsets.all(6),
                          child: const Icon(
                            Icons.remove_red_eye_rounded,
                            color: accentColor,
                            size: 22,
                          ),
                        )
                      ],
                    ),
                    const SizedBox(height: 16),
                    //Profile info
                    Text(
                      "Richa Sinha",
                      style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w700,
                          fontSize: 10,
                          color: Colors.black),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Hindi,English,Maithli",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w700,
                        fontSize: 10,
                        color: Colors.grey[700],
                      ),
                    ),
                    const SizedBox(height: 4),

                    Text(
                      "District: Patna,Bihar",
                      style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w700,
                          fontSize: 10,
                          color: Colors.grey[700]),
                    ),
                    const SizedBox(height: 26),
                    //Settings

                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text("Settings",
                          style: GoogleFonts.poppins(
                            color: accentColor,
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          )),
                    ),
                    const SizedBox(height: 10),
                    _buildSettingTile("Language"),
                    _buildSettingTile("Notification"),
                    _buildSettingTile("Policies"),
                    _buildSettingTile("Visibility"),
                    const SizedBox(height: 26),
                    //My Content
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Content",
                        style: GoogleFonts.poppins(
                          color: accentColor,
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),

                    _buildContentTile(
                      "My Post",
                      "12",
                    ),
                    const SizedBox(height: 26),
                    //User Post
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "User Post",
                        style: GoogleFonts.poppins(
                          color: accentColor,
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildPostGrid(),
                  ],
                )),
          )),
    );
  }

  //BUILD SETTINGS TILE
  Widget _buildSettingTile(String title) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16),
            title: Text(
              title,
              style: GoogleFonts.poppins(
                  fontSize: 16, fontWeight: FontWeight.w500),
            ),
            trailing: const Icon(Iconsax.arrow_right_3, size: 18),
            onTap: () {},
          ),
        ),
        const SizedBox(height: 18)
      ],
    );
  }

  //-----------------My Content Tile--------------
  Widget _buildContentTile(String title, String value) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16),
            title: Text(
              title,
              style: GoogleFonts.poppins(
                  fontSize: 16, fontWeight: FontWeight.w500),
            ),
            trailing: Text(
              value,
              style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black),
            ),
          ),
        ),
        SizedBox(height: 8),
      ],
    );
  }

  //User Post Grid
  Widget _buildPostGrid() {
    final posts = [
      {'type': 'voice'},
      {'type': 'image', 'url': 'assets/public_problem.png'},
      {'type': 'text', 'content': 'Frequent Road Accident'},
      {'type': 'voice'},
      {'type': 'image', 'url': 'assets/public_problem1.png'},
      {'type': 'text', 'content': 'Stop Corruption!'},
    ];
    return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: posts.length,
        itemBuilder: (context, index) {
          final post = posts[index];
          if (post['type'] == 'voice') {
            return _voiceCard();
          } else if (post['type'] == 'image') {
            return _imageCard(post['url']!);
          } else {
            return _textCard(post['content']!);
          }
        });
  }

  Widget _voiceCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.orange.shade200),
      ),
      child: Center(
        child: Icon(Iconsax.play_circle, color: Colors.orange, size: 32),
      ),
    );
  }

  Widget _imageCard(String url) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.asset(url, fit: BoxFit.cover),
    );
  }

  Widget _textCard(String text) {
    return Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.orange.shade200),
        ),
        child: Center(
          child: Text(
            text,
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: Colors.black87,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        ));
  }
}
