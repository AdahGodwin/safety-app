import 'package:flutter/material.dart';
import 'package:safety_app/presentation/home/screens/home_screen.dart';
import 'package:safety_app/presentation/profile/screens/profile_screen.dart';
import 'package:safety_app/presentation/settings/screens/settings_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int currentIndex = 0;

  final List<Widget> _pages = [
    HomeScreen(),
    Center(child: Text('Map', style: TextStyle(fontSize: 24))),
    ProfileScreen(),
    SettingsScreen(),
  ];
  void _onItemTapped(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: false,
      body: _pages[currentIndex],
      floatingActionButton: FloatingActionButton(
        elevation: 2,
        shape: CircleBorder(),
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        height: 90,
        shape: const CircularNotchedRectangle(), // Enables the notch
        notchMargin: 8.0,

        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            // Left side of the bottom bar
            _buildTabItem(index: 0, icon: Icons.home, label: 'Home'),
            _buildTabItem(index: 1, icon: Icons.map, label: 'Map'),
            _buildTabItem(index: 2, icon: Icons.person, label: 'Profile'),
            _buildTabItem(index: 3, icon: Icons.settings, label: 'Settings'),
          ],
        ),
      ),
    );
  }

  Widget _buildTabItem({
    required int index,
    required IconData icon,
    String? label,
  }) {
    final bool isSelected = currentIndex == index;

    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: () => _onItemTapped(index),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 24,
                color: isSelected
                    ? Theme.of(context).primaryColor
                    : Colors.grey[600],
              ),
              if (label != null) ...[
                SizedBox(height: 4),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 11,
                    color: isSelected
                        ? Theme.of(context).primaryColor
                        : Colors.grey[600],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
