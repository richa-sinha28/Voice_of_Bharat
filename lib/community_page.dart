import 'package:flutter/material.dart';
import 'dart:math';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';

class CommunityPage extends StatefulWidget {
  const CommunityPage({super.key});

  @override
  State<CommunityPage> createState() => _CommunityPageState();
}

class _CommunityPageState extends State<CommunityPage> {
  late String selectedQuote;

  final List<String> quotes = [
    "Every voice matters — let yours be heard.",
    "Small words can spark big change.",
    "Be bold, be kind, be vocal.",
    "Share ideas that make a difference.",
    "Let your thoughts light the way for others."
        "Speak your mind, inspire others!"
  ];

  @override
  void initState() {
    selectedQuote = quotes[Random().nextInt(quotes.length)];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [
            Color.fromARGB(255, 253, 157, 61), // Saffron
            Color(0xFFFFFFFF), // White
            Color.fromARGB(255, 57, 157, 48), // Green
          ], begin: Alignment.topLeft, end: Alignment.bottomRight),
        ),
        child: SafeArea(
            child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Community",
                    style: GoogleFonts.poppins(
                      color: const Color(0xFF2E3A59),
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Icon(
                    Iconsax.notification,
                    color: Colors.black87,
                    size: 22,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 1),
            //MOTIVATIONAL PAGE

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 27),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    gradient: const LinearGradient(colors: [
                      Color(0xFFFFC371),
                      Color(0xFFFF5F6D),
                    ], begin: Alignment.topLeft, end: Alignment.bottomRight),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      )
                    ]),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Iconsax.quote_up, color: Colors.white, size: 30),
                    const SizedBox(height: 10),
                    Text(
                      selectedQuote,
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Align(
                      alignment: Alignment.bottomRight,
                      child: Icon(Iconsax.quote_down,
                          color: Colors.white70, size: 24),
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 17),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Trending Topics",
                    style: GoogleFonts.poppins(
                        fontSize: 20, fontWeight: FontWeight.w700),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Iconsax.filter, size: 20),
                    splashRadius: 20,
                  )
                ],
              ),
            ),
            Expanded(
                child: ListView.separated(
              itemCount: 5,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final posts = [
                  {
                    "profileImage": "assets/profile_pic.png",
                    "name": "Richa Sinha",
                    "problemTitle":
                        "Maharashtra – “Water Scarcity in Rural Areas”",
                    "description":
                        "Many villages are still struggling with irregular water supply. Even after government schemes, people depend on tankers. We need better implementation of sustainable water systems."
                  },
                  {
                    "profileImage": "assets/profile_pic.png",
                    "name": "Bhabya Jha",
                    "problemTitle": "Delhi – “Air Pollution Affecting Health”",
                    "description":
                        "The pollution levels are rising again. Even with smog towers and bans on vehicles, air quality is still bad. Schools and offices are impacted, and people face breathing issues daily."
                  },
                  {
                    "profileImage": "assets/profile_pic.png",
                    "name": "Riya Sinha",
                    "problemTitle":
                        "Uttar Pradesh – “Unemployment After Graduation”",
                    "description":
                        "A lot of students complete degrees but don’t get jobs. There’s a big gap between what we study and what companies actually need. More training and placement support is needed."
                  },
                  {
                    "profileImage": "assets/profile_pic.png",
                    "name": "Shruti Sinha",
                    "problemTitle": "Punjab – “Drug Abuse Among Youth”",
                    "description":
                        "Drug addiction is ruining the future of many young people. Awareness programs and strict actions are needed to protect our youth."
                  },
                  {
                    "profileImage": "assets/profile_pic.png",
                    "name": "Arpita Raj",
                    "problemTitle":
                        "Assam – “Poor Road Connectivity in Villages”",
                    "description":
                        "ome villages still lack proper roads. During rainy seasons, people can’t even reach schools or hospitals easily. Development should reach every corner."
                  },
                ];
                final post = posts[index];
                return CommunityPostCard(
                    profileImage: post['profileImage']!,
                    name: post["name"]!,
                    problemTitle: post["problemTitle"]!,
                    description: post["description"]!,
                    likeCount: 10 + index,
                    commentCount: 2 + index,
                    shareCount: 1 + index,
                    onJoinVoice: () {
                      ScaffoldMessenger.of(context)
                          .showSnackBar(SnackBar(content: Text("Join Voice")));
                    });
              },
            ))
          ],
        )),
      ),
    );
  }
}

class CommunityPostCard extends StatelessWidget {
  final String profileImage;
  final String name;
  final String problemTitle;
  final String description;
  final int likeCount;
  final int commentCount;
  final int shareCount;
  final VoidCallback onJoinVoice;

  const CommunityPostCard(
      {super.key,
      required this.profileImage,
      required this.name,
      required this.problemTitle,
      required this.description,
      required this.likeCount,
      required this.commentCount,
      required this.shareCount,
      required this.onJoinVoice});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 18),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.25),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundImage: AssetImage(profileImage),
              ),
              const SizedBox(width: 10),
              Text(
                name,
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              )
            ],
          ),
          const SizedBox(height: 10),
          Text(problemTitle,
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: Colors.grey[700],
                height: 1.4,
              )),
          const SizedBox(height: 6),

          // Description
          Text(
            description,
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: Colors.grey[700],
              height: 1.4,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Iconsax.like_15, size: 18),
                  const SizedBox(width: 4),
                  Text('$likeCount'),
                  const SizedBox(width: 16),
                  Icon(Iconsax.message_2, size: 18),
                  const SizedBox(width: 4),
                  Text('$commentCount'),
                  const SizedBox(width: 16),
                  Icon(Iconsax.share4, size: 18),
                  const SizedBox(width: 5),
                  Text('$shareCount'),
                ],
              ),
              ElevatedButton.icon(
                onPressed: onJoinVoice,
                icon: const Icon(Iconsax.microphone_2, size: 16),
                label: Text("Join Voice",
                    style: GoogleFonts.poppins(fontSize: 13)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 206, 245, 63),
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
