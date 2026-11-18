import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import 'package:mero_din_app/features/feedback/presentation/pages/feedback_page_public.dart';
import 'package:mero_din_app/features/welcome_screen/presentation/pages/activity_page.dart';
import 'package:mero_din_app/features/welcome_screen/presentation/pages/clean_kathmandu_screen.dart';

@RoutePage()
class NavigationBarPage extends StatefulWidget {
  const NavigationBarPage({super.key});

  @override
  State<NavigationBarPage> createState() => _NavigationBarPageState();
}

class _NavigationBarPageState extends State<NavigationBarPage> {
  int _selectedIndex = 0;

  void _onNavigate(int index) {
    if (index < 0 || index >= 3) return;

    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Replace these with the corresponding screens in your new project.
    final pages = <Widget>[
      const CleanKathmanduScreen(),
      const ActivityPage(),
      FeedbackPagePublic(onNavigate: _onNavigate),
      // const ClusterSelectionMapScreen(),
      // WasteRequestScreen(onNavigate: _onNavigate),
    ];

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: IndexedStack(index: _selectedIndex, children: pages),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _onNavigate(0),
        backgroundColor: const Color(0xFF2E7D32),
        child: const Icon(Icons.home, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        color: const Color(0xFF2E7D32),
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                icon: Icons.local_activity,
                label: 'Activity',
                index: 1,
              ),
              _buildNavItem(icon: Icons.map, label: 'Map', index: 2),
              const SizedBox(width: 40),
              _buildNavItem(icon: Icons.feedback, label: 'Feedback', index: 3),
              _buildNavItem(icon: Icons.login, label: 'Login', index: 4),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required int index,
  }) {
    final isSelected = _selectedIndex == index;

    return GestureDetector(
      onTap: () => _onNavigate(index),
      child: SizedBox(
        width: 64,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 20, color: Colors.white),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                color: Colors.white,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
