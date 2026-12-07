import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/core/constants/strings.dart';
import 'package:mero_din_app/features/auth/presentation/pages/customer_login_page.dart';
import 'package:mero_din_app/features/feedback/presentation/bloc/bloc/feedback_bloc.dart';
import 'package:mero_din_app/features/feedback/presentation/bloc/bloc/waste_collection_bloc.dart';
import 'package:mero_din_app/features/feedback/presentation/pages/feedback_page_public.dart';
import 'package:mero_din_app/features/feedback/presentation/pages/waste_request_screen.dart';
import 'package:mero_din_app/features/welcome_screen/presentation/pages/activity_page.dart';
import 'package:mero_din_app/features/welcome_screen/presentation/pages/clean_kathmandu_screen.dart';
import 'package:mero_din_app/injection_container.dart';

@RoutePage()
class NavigationBarPage extends StatefulWidget {
  final int initialIndex;
  const NavigationBarPage({super.key, this.initialIndex = 0});

  @override
  State<NavigationBarPage> createState() => _NavigationBarPageState();
}

class _NavigationBarPageState extends State<NavigationBarPage> {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();

    _selectedIndex = widget.initialIndex.clamp(0, 5);
  }

  // Navigation indexes:
  // 0 = Home
  // 1 = Activity
  // 2 = Map
  // 3 = Feedback
  // 4 = Waste Request
  // 5 = Login

  void _onNavigate(int index) {
    if (index < 0 || index > 5) return;

    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      const CleanKathmanduScreen(), // 0 Home
      const ActivityPage(), // 1 Activity
      const SizedBox(), // 2 Map placeholder

      FeedbackPagePublic(onNavigate: _onNavigate), // 3 Feedback

      WasteRequestScreenPublic(onNavigate: _onNavigate), // 4 Waste Request

      SignInPage2(
        clientCode: AppString.clientCode,
        imageUrl: AppString.signInPageLogoPath,
        phoneNumber: '',
        name: AppString.signInPageCompanyName,
      ), // 5 Login
    ];

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<FeedbackPublicBloc>()),
        BlocProvider(create: (_) => sl<WasteCollectionPublicBloc>()),
      ],
      child: Scaffold(
        resizeToAvoidBottomInset: false,

        // Maintain page state while navigating.
        body: IndexedStack(index: _selectedIndex, children: pages),

        // Center Home Button
        floatingActionButton: FloatingActionButton(
          onPressed: () => _onNavigate(0),
          backgroundColor: const Color(0xFF2E7D32),
          elevation: 8,
          child: const Icon(Icons.home, size: 24, color: Colors.white),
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
                // Activity
                _buildNavItem(
                  icon: Icons.local_activity,
                  label: 'Activity',
                  index: 1,
                ),

                // Map
                _buildNavItem(icon: Icons.map, label: 'Map', index: 2),

                // Space for center Home button
                const SizedBox(width: 40),

                // Feedback and Waste Request share one tab.
                _buildNavItem(
                  icon: Icons.feedback,
                  label: 'Feedback',
                  index: 3,
                  isSelected: _selectedIndex == 3 || _selectedIndex == 4,
                ),

                // Login
                _buildNavItem(icon: Icons.login, label: 'Login', index: 5),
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
    bool? isSelected,
  }) {
    final bool selected = isSelected ?? _selectedIndex == index;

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
                fontWeight: selected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
