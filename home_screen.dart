import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../services/quran_service.dart';
import 'quran_screen.dart';
import 'hadith_screen.dart';
import 'prayer_screen.dart';
import 'stories_screen.dart';
import 'chat_screen.dart';
import 'quiz_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  List<Surah> surahs = [];

  @override
  void initState() {
    super.initState();
    _loadSurahs();
  }

  void _loadSurahs() async {
    surahs = await QuranService.getSurahs();
    setState(() {});
  }

  final pages = [
    QuranScreen(surahs: surahs),
    const HadithScreen(),
    const PrayerScreen(),
    const StoriesScreen(),
    const ChatScreen(),
    const QuizScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background
          Positioned.fill(
            child: Lottie.asset(
              'assets/lottie/mosque.json',
              fit: BoxFit.cover,
              repeat: true,
            ),
          ),
          pages[currentIndex],
          // Bottom Navigation
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: _buildBottomNav(),
          ),
          // Developer Signature
          Positioned(
            bottom: 90,
            right: 20,
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.green, Colors.green.shade600],
                    ),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: const Text(
                    'ADJOU NABIH',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  'ادعولي بالهداية 🤲',
                  style: TextStyle(fontSize: 11, color: Colors.white70),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 20)],
      ),
      child: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) => setState(() => currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'القرآن'),
          BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: 'الأحاديث'),
          BottomNavigationBarItem(icon: Icon(Icons.schedule), label: 'الصلاة'),
          BottomNavigationBarItem(icon: Icon(Icons.article), label: 'القصص'),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'محادثة'),
          BottomNavigationBarItem(icon: Icon(Icons.quiz), label: 'مسابقة'),
        ],
      ),
    );
  }
}