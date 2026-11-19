import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/feedback/presentation/bloc/bloc/waste_collection_bloc.dart';
import 'package:mero_din_app/features/feedback/presentation/pages/waste_request_screen.dart';

import 'package:mero_din_app/injection_container.dart';

import 'package:mero_din_app/features/feedback/presentation/pages/feedback_page_public.dart';
import 'package:mero_din_app/features/feedback/presentation/bloc/bloc/feedback_bloc.dart';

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
    if (index < 0 || index >= 5) return;

    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      const CleanKathmanduScreen(), // 0
      const ActivityPage(), // 1
      // Add your map page here      // 2
      const SizedBox(), // Temporary placeholder
      FeedbackPagePublic(
        // 3
        onNavigate: _onNavigate,
      ),
      WasteRequestScreen(
        // 4
        onNavigate: _onNavigate,
      ),
    ];

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<FeedbackBloc>()),
        BlocProvider(create: (_) => sl<WasteCollectionBloc>()),
      ],
      child: Scaffold(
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
                _buildNavItem(
                  icon: Icons.feedback,
                  label: 'Feedback',
                  index: 3,
                ),
                _buildNavItem(
                  icon: Icons.login,
                  label: 'Login',
                  index: 0, // Change to your actual login index
                ),
              ],
            ),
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
