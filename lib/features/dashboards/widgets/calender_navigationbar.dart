import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:mero_din_app/features/currentTeamInfo/domain/entities/current_team_info_entity.dart';
import 'package:mero_din_app/features/meeting/presentation/pages/meeting_page.dart';
import 'package:mero_din_app/features/event/presentation/pages/event_page.dart';
import 'package:mero_din_app/features/schedule/presentation/pages/schedule_page.dart';
import 'package:mero_din_app/features/calls/presentation/pages/call_page.dart';
import 'package:mero_din_app/features/RemainderInfo/presentation/pages/remainder_info_page.dart';

@RoutePage()
class CalenderNavigationBar extends StatefulWidget {
  const CalenderNavigationBar({super.key, required this.currentTeamInfo});
  final CurrentTeamInfoEntity currentTeamInfo;

  @override
  State<CalenderNavigationBar> createState() => _CalenderNavigationBarState();
}

class _CalenderNavigationBarState extends State<CalenderNavigationBar> {
  int _selectedIndex = 2;

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      MeetingPage(currentTeamInfo: widget.currentTeamInfo),
      EventPage(currentTeamInfo: widget.currentTeamInfo),
      SchedulePage(currentTeamInfo: widget.currentTeamInfo),
      CallsPage(currentTeamInfo: widget.currentTeamInfo),
      RemainderInfoPage(currentTeamInfo: widget.currentTeamInfo),
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: const Color(0xff6200ee),
        unselectedItemColor: const Color(0xff757575),
        type: BottomNavigationBarType.fixed,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.groups_outlined),
            activeIcon: Icon(Icons.groups),
            label: "Meetings",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.event_outlined),
            activeIcon: Icon(Icons.event),
            label: "Events",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.access_time_outlined),
            activeIcon: Icon(Icons.access_time_filled),
            label: "Schedule",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.call_outlined),
            activeIcon: Icon(Icons.call),
            label: "Calls",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.alarm_outlined),
            activeIcon: Icon(Icons.alarm),
            label: "Reminders",
          ),
        ],
      ),
    );
  }
}
