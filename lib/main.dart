import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Custom Bottom Nav with Badges',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ContentView(),
    );
  }
}

class ContentView extends StatefulWidget {
  const ContentView({super.key});

  @override
  State<ContentView> createState() => _ContentViewState();
}

class _ContentViewState extends State<ContentView> {
  int selectedIndex = 0;

  // Example badge counts
  final List<int> badgeCounts = [2, 5, 1, 0];

  final List<Widget> pages = const [
    Center(child: Text("🏠 Home Screen")),
    Center(child: Text("🛒 Cart Screen")),
    Center(child: Text("🔍 Search Screen")),
    Center(child: Text("👤 Profile Screen")),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true, // for smooth FAB overlap
      body: pages[selectedIndex],

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const MainScreen()),
          );
        },
        child: const Icon(Icons.add, size: 30),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
        ),
        child: BottomAppBar(
          shape: const CircularNotchedRectangle(),
          notchMargin: 8,
          color: Colors.white,
          elevation: 8,
          child: SizedBox(
            height: 70,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildTabIcon(Icons.home, 0, badgeCount: badgeCounts[0]),
                _buildTabIcon(Icons.shopping_cart, 1, badgeCount: badgeCounts[1]),
                const SizedBox(width: 40), // space for FAB
                _buildTabIcon(Icons.search, 2, badgeCount: badgeCounts[2]),
                _buildTabIcon(Icons.person, 3, badgeCount: badgeCounts[3]),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTabIcon(IconData icon, int index, {int badgeCount = 0}) {
    return InkWell(
      onTap: () {
        setState(() => selectedIndex = index);
      },
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(
              icon,
              size: 28,
              color: selectedIndex == index ? Colors.blue : Colors.grey,
            ),
          ),
          if (badgeCount > 0)
            Positioned(
              right: 0,
              top: -2,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(12),
                ),
                constraints: const BoxConstraints(
                  minWidth: 20,
                  minHeight: 20,
                ),
                child: Text(
                  '$badgeCount',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// Example screen opened from FAB
class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("➕ Main Screen")),
      body: const Center(
        child: Text("This is the Main Screen", style: TextStyle(fontSize: 22)),
      ),
    );
  }
}
