import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconsax/iconsax.dart';

class HeatTopic extends StatefulWidget {
  const HeatTopic({super.key});

  @override
  State<HeatTopic> createState() => _HeatTopicState();
}

class _HeatTopicState extends State<HeatTopic> {
  int selectedTab = 0;
  final tabs = ["Local", "District", "State", "National"];

  final Map<String, List<Map<String, dynamic>>> topicsByCategory = {
    "Local": [
      {
        "image": "assets/road.png",
        "title": "CRACKED ROAD",
        "urgency": "High",
        "urgencyColor": Colors.red,
        "voices": "12,549",
        "trend": 10
      },
      {
        "image": "assets/tree.png",
        "title": "UNCHECKED CUTTING OF TREES",
        "urgency": "High",
        "urgencyColor": Colors.red,
        "voices": "20,000",
        "trend": 9
      },
      {
        "image": "assets/powercut.png",
        "title": "POWER CUT ",
        "urgency": "Medium",
        "urgencyColor": Colors.amber,
        "voices": "2000",
        "trend": 6
      },
      {
        "image": "assets/govschool.png",
        "title": "LACK OF GOVERNMENT SCHOOL",
        "urgency": "Medium",
        "urgencyColor": Colors.amber,
        "voices": "5000",
        "trend": 5
      },
      {
        "image": "assets/drainage.png",
        "title": "DRAINAGE PROBLEM",
        "urgency": "Low",
        "urgencyColor": const Color.fromARGB(255, 9, 183, 0),
        "voices": "849",
        "trend": -2
      },
    ],
    "District": [
      {
        "image": "assets/hospital.png",
        "title": "HOSPITAL OVERCROWDED",
        "urgency": "High",
        "urgencyColor": Colors.red,
        "voices": "25,958",
        "trend": 8
      },
      {
        "image": "assets/cropdisease.png",
        "title": "CROP DISEASE",
        "urgency": "Medium",
        "urgencyColor": Colors.amber,
        "voices": "16,437",
        "trend": 5
      },
      {
        "image": "assets/contaminatedwater.png",
        "title": "CONTAMINATED WATER",
        "urgency": "Low",
        "urgencyColor": const Color.fromARGB(255, 9, 183, 0),
        "voices": "9,543",
        "trend": 3
      },
    ],
    "State": [
      {
        "image": "assets/bridge.png",
        "title": "BRIDGE CONSTRUCTION",
        "urgency": "High",
        "urgencyColor": Colors.red,
        "voices": "52,549",
        "trend": 7
      },
      {
        "image": "assets/fire.png",
        "title": "FIRE IN INDUSTRY AREA",
        "urgency": "High",
        "urgencyColor": Colors.red,
        "voices": "32,549",
        "trend": 6
      },
      {
        "image": "assets/mining.png",
        "title": "ILLEGAL MINING",
        "urgency": "High",
        "urgencyColor": Colors.red,
        "voices": "42,549",
        "trend": 5
      },
      {
        "image": "assets/busstrike.png",
        "title": "STRIKE",
        "urgency": "Low",
        "urgencyColor": const Color.fromARGB(255, 9, 183, 0),
        "voices": "12,549",
        "trend": 4
      },
    ],
    "National": [
      {
        "image": "assets/neetscam.png",
        "title": "NEET EXAM SCAM",
        "urgency": "High",
        "urgencyColor": Colors.red,
        "voices": "82,549",
        "trend": 15
      },
      {
        "image": "assets/delhiair.png",
        "title": "DELHI AIR POLLUTION",
        "urgency": "High",
        "urgencyColor": Colors.red,
        "voices": "30,764",
        "trend": 12
      },
      {
        "image": "assets/farmer.png",
        "title": "FARMER PROTEST",
        "urgency": "Medium",
        "urgencyColor": Colors.amber,
        "voices": "13,700",
        "trend": -2
      },
    ]
  };

  @override
  Widget build(BuildContext context) {
    final selectedCategory = tabs[selectedTab];
    final topics = topicsByCategory[selectedCategory]!;
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 253, 157, 61), // Saffron
              Color(0xFFFFFFFF), // White
              Color.fromARGB(255, 57, 157, 48),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Top AppBar
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Iconsax.arrow_left, color: Colors.black),
                    ),
                    const Spacer(),
                    Text(
                      'Heat Topics',
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF2E3A59),
                      ),
                    ),
                    const Spacer(),
                    const SizedBox(width: 40),
                  ],
                ),
                const SizedBox(height: 10),

                //  Tabs Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(tabs.length, (index) {
                    final isSelected = selectedTab == index;
                    return GestureDetector(
                      onTap: () => setState(() => selectedTab = index),
                      child: Column(
                        children: [
                          Text(
                            tabs[index],
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: isSelected
                                  ? const Color(0xFFFF7043)
                                  : Colors.grey[600],
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                            ),
                          ),
                          const SizedBox(height: 4),
                          if (isSelected)
                            Container(
                              height: 3,
                              width: 30,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFFFFA726),
                                    Color(0xFFFF7043)
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                        ],
                      ),
                    );
                  }),
                ),

                const SizedBox(height: 20),

                //  Topic Cards

                ListView.builder(
                  itemCount: topics.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    final topic = topics[index];
                    final int trend = topic["trend"];
                    final bool isPositive = trend >= 0;

                    return Container(
                      margin: const EdgeInsets.only(bottom: 20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.shade300,
                            blurRadius: 8,
                            spreadRadius: 3,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          //  Image
                          ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(16),
                            ),
                            child: Image.asset(
                              topic["image"],
                              height: 160,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),

                          //  Info Section
                          Padding(
                            padding: const EdgeInsets.all(14),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  topic["title"],
                                  style: GoogleFonts.poppins(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: const Color(0xFF1A237E),
                                  ),
                                ),
                                const SizedBox(height: 6),

                                //  Voices + Urgency
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "${topic["voices"]} voices",
                                      style: GoogleFonts.poppins(
                                        fontSize: 13,
                                        color: Colors.grey[700],
                                      ),
                                    ),
                                    Text(
                                      "Urgency: ${topic["urgency"]}",
                                      style: GoogleFonts.poppins(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                        color: topic["urgencyColor"],
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),

                                Text(
                                  "Urgency Trend",
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    color: Colors.grey[600],
                                  ),
                                ),
                                const SizedBox(height: 8),

                                //  Graph 
                                Row(
                                  children: [
                                    Expanded(
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        children: List.generate(5, (barIndex) {
                                          // Proper ups & downs
                                          double height = 10 +
                                              ((barIndex + 1) *
                                                  (isPositive
                                                      ? trend.toDouble()
                                                      : trend.abs() / 2));

                                          return Expanded(
                                            child: Container(
                                              margin:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 2),
                                              height: height,
                                              decoration: BoxDecoration(
                                                color: isPositive
                                                    ? const Color.fromARGB(
                                                        255, 252, 105, 0)
                                                    : Colors.redAccent,
                                                borderRadius:
                                                    BorderRadius.circular(6),
                                              ),
                                            ),
                                          );
                                        }),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Text(
                                      "$trend%",
                                      style: GoogleFonts.poppins(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: isPositive
                                            ? Colors.green
                                            : Colors.red,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
