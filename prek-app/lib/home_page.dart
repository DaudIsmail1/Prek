import 'package:flutter/material.dart';
import 'dart:math';
import 'package:_2025_prek/settings_page.dart';
import 'package:_2025_prek/mood_page.dart';
import 'package:_2025_prek/pages/entry_history_page.dart';
import 'package:_2025_prek/profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => HomePageState();
}

class HomePageState extends State<HomePage> {
  final affirmations = [
    "I am super grateful for all the small joys that today brings.",
    "I am worthy of love, peace, and happiness.",
    "Each moment is a chance to start fresh.",
    "I choose to focus on what I can control.",
    "My heart is open to gratitude and kindness.",
    "I am exactly where I need to be right now.",
    "I trust the timing of my life.",
    "I strive to better myself every day.",
    "I am working towards becoming a better version of myself.",
    "I choose to give myself grace, even when faced with challenges.",
    "I will continue to grow into the best version of myself.",
    "I surround myself with people who make me laugh and appreciate my presence.",
    "I'm allowed to move at my own pace today.",
    "Nothing is wrong with taking things slowly.",
    "I can give myself grace and still grow.",
    "I don't need to have everything figured out.",
    "I'm being kinder to myself than I was before.",
    "It's okay if today feels a little heavy.",
    "This moment doesn't define the whole day.",
    "Tomorrow doesn't need to be planned yet.",
    "I can take today one decision at a time.",
    "I'm learning how to listen to myself.",
    "Today, showing up is enough.",
    "I'm allowed to change my mind.",
    "I can pause without falling behind.",
    "I can handle what comes next.",
  ];

  late String dailyAffirmation;
  int _currentIndex = 1;

  @override
  void initState() {
    super.initState();
    dailyAffirmation = getAffirmationForToday();
  }

  String getAffirmationForToday() {
    final today = DateTime.now();
    final seed = today.year * 10000 + today.month * 100 + today.day;
    final random = Random(seed);
    return affirmations[random.nextInt(affirmations.length)];
  }

  @override
  Widget build(BuildContext context) {
    const textColor = Color(0xFF94697E);
    const softWhite = Color(0xFFFFFFFF);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 20,
      ),
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFF1F5), Color(0xFFFFF8EE)],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: Column(
              children: [
                Container(
                  height: 120,
                  width: 120,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(35),
                    image: const DecorationImage(
                      image: AssetImage('images/prek-logo2.png'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                const Text(
                  "Welcome Back 🌞",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: textColor,
                    letterSpacing: 0.5,
                  ),
                ),

                const SizedBox(height: 30),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 35,
                  ),
                  margin: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: softWhite.withAlpha(180),
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.pink.withAlpha(25),
                        blurRadius: 15,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Text(
                    '"$dailyAffirmation"',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 18,
                      fontStyle: FontStyle.italic,
                      height: 1.6,
                      color: textColor,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.local_florist_outlined,
                      color: textColor,
                      size: 16,
                    ),
                    SizedBox(width: 8),
                    Text(
                      "Your next affirmation will appear tomorrow",
                      style: TextStyle(color: textColor, fontSize: 14),
                    ),
                    SizedBox(width: 8),
                    Icon(
                      Icons.local_florist_outlined,
                      color: textColor,
                      size: 16,
                    ),
                  ],
                ),

                const SizedBox(height: 40),

                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(40),
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFFFFC567),
                        Color(0xFFFB7DA8),
                        Color(0xFF058CD7),
                      ],
                    ),
                  ),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 50,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(40),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const MoodPage(),
                        ),
                      );
                    },
                    child: const Text(
                      "Start Reflection",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 80),
              ],
            ),
          ),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFFFB7DA8),
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            label: 'Settings',
          ),
        ],
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });

          if (index == 0) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const EntryHistoryPage()),
            );
          } else if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProfilePage()),
            );
          } else if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SettingsPage()),
            );
          }
        },
      ),
    );
  }
}
