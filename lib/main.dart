Dart

import 'package:flutter/material.dart';

void main() {
  runApp(const AhdungTVApp());
}

class AhdungTVApp extends StatelessWidget {
  const AhdungTVApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AhdungTV',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1565C0),
        ),
        useMaterial3: true,
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;

  final List<Widget> pages = const [
    HomePage(),
    ContentPage(
      title: 'သတင်းများ',
      subtitle: 'ဖားကန့်ဒေသ၏ နောက်ဆုံးရသတင်းများ',
      icon: Icons.newspaper,
    ),
    ContentPage(
      title: 'ဗီဒီယိုများ',
      subtitle: 'ဒေသတွင်း ဗီဒီယိုများနှင့် အစီအစဉ်များ',
      icon: Icons.play_circle,
    ),
    ContentPage(
      title: 'သင်ယူလေ့လာရန်',
      subtitle: 'ပညာရေး၊ Piano၊ Guitar နှင့် သင်ခန်းစာများ',
      icon: Icons.school,
    ),
    ContentPage(
      title: 'ကိုယ်ရေးအချက်အလက်',
      subtitle: 'AhdungTV အသုံးပြုသူ Profile',
      icon: Icons.person,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'AhdungTV',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
      ),
      body: pages[selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'မူလ',
          ),
          NavigationDestination(
            icon: Icon(Icons.newspaper),
            label: 'သတင်း',
          ),
          NavigationDestination(
            icon: Icon(Icons.play_circle_outline),
            label: 'ဗီဒီယို',
          ),
          NavigationDestination(
            icon: Icon(Icons.school_outlined),
            label: 'သင်ခန်းစာ',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: const Color(0xFF1565C0),
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome to AhdungTV',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Text(
                'ဖားကန့်ဒေသအတွက် လူမှုအသိုင်းအဝိုင်း Platform',
                style: TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        const Text(
          'AhdungTV ဝန်ဆောင်မှုများ',
          style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        const FeatureCard(
          icon: Icons.newspaper,
          title: 'ဒေသသတင်းများ',
          subtitle: 'ဖားကန့်ဒေသ၏ သတင်းနှင့် အချက်အလက်များ',
        ),
        const FeatureCard(
          icon: Icons.video_library,
          title: 'ဗီဒီယိုများ',
          subtitle: 'ဒေသခံများ၏ ဗီဒီယိုနှင့် မီဒီယာများ',
        ),
        const FeatureCard(
          icon: Icons.school,
          title: 'ပညာရေးနှင့် သင်ခန်းစာ',
          subtitle: 'Piano၊ Guitar နှင့် အခြားသင်ခန်းစာများ',
        ),
        const FeatureCard(
          icon: Icons.church,
          title: 'အသင်းတော်များ',
          subtitle: 'Church နှင့် ဘာသာရေးဆိုင်ရာ အကြောင်းအရာများ',
        ),
        const FeatureCard(
          icon: Icons.people,
          title: 'လူမှုအသိုင်းအဝိုင်း',
          subtitle: 'ဖားကန့်ဒေသခံများအတွက် အွန်လိုင်းပလက်ဖောင်း',
        ),
        const SizedBox(height: 20),
        const Center(
          child: Text(
            'AhdungTV Version 1.0',
            style: TextStyle(color: Colors.grey),
          ),
        ),
      ],
    );
  }
}

class FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const FeatureCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, size: 32, color: const Color(0xFF1565C0)),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}

class ContentPage extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;

  const ContentPage({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 70, color: const Color(0xFF1565C0)),
            const SizedBox(height: 20),
            Text(
              title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              subtitle,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            const Text(
              'မကြာမီ အသုံးပြုနိုင်ပါမည်။',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
