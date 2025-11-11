import 'package:flutter/material.dart';
import 'package:voiceofbharat/profilepage.dart';
import 'package:voiceofbharat/record.dart';
import 'community_page.dart';
import 'heat_topic.dart';

void main() {
  runApp(const VoiceofBharat());
}

class VoiceofBharat extends StatelessWidget {
  const VoiceofBharat({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Voice of Bharat',
      theme: ThemeData(
        primaryColor: const Color(0xFF1E1E2C),
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.black87),
        ),
        useMaterial3: true,
      ),
      home: const HomeNavigator(),
    );
  }
}

class HomeNavigator extends StatefulWidget {
  const HomeNavigator({super.key});

  @override
  State<HomeNavigator> createState() => _HomeNavigatorState();
}

class _HomeNavigatorState extends State<HomeNavigator> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    CommunityPage(),
    Record(),
    HeatTopic(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true, 
      body: _pages[_currentIndex],
      //-----------Navigation Bar of the app------------------

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: const Color.fromARGB(255, 255, 17, 0),
        unselectedItemColor: Colors.black54,
        backgroundColor: Colors.transparent, 
        elevation: 0, 
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.people_rounded, size: 28),
            label: "Community",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.mic_rounded, size: 28),
            label: "Record",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_fire_department, size: 28),
            label: "Hot Topics",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person, size: 28),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
