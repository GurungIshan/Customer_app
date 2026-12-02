import 'package:flutter/material.dart';

class CustomerDashboardDrawer extends StatelessWidget {
  final String companyName;
  final String companyAddress;
  final String companyPhone;
  final String customerName;
  final String cardNo;
  final ValueChanged<int> onNavigate;
  final VoidCallback onLogout;

  const CustomerDashboardDrawer({
    super.key,
    required this.companyName,
    required this.companyAddress,
    required this.companyPhone,
    required this.customerName,
    required this.cardNo,
    required this.onNavigate,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(
              color: Color(0xFF2E7D32),
            ),
            accountName: Text(companyName),
            accountEmail: Text(companyAddress),
            currentAccountPicture: const CircleAvatar(
              child: Icon(Icons.business, size: 35),
            ),
            otherAccountsPictures: const [],
          ),
          ListTile(
            leading: const Icon(Icons.dashboard),
            title: const Text('Dashboard'),
            onTap: () {
              Navigator.pop(context);
              onNavigate(0);
            },
          ),
          ListTile(
            leading: const Icon(Icons.delete_outline),
            title: const Text('Waste Collection Request'),
            onTap: () {
              Navigator.pop(context);
              onNavigate(1);
            },
          ),
          ListTile(
            leading: const Icon(Icons.feedback_outlined),
            title: const Text('Feedback / Complaint'),
            onTap: () {
              Navigator.pop(context);
              onNavigate(2);
            },
          ),
          const Spacer(),
          ListTile(
            leading: const Icon(Icons.person_outline),
            title: Text(customerName),
            subtitle: Text(cardNo),
          ),
          ListTile(
            leading: const Icon(Icons.phone),
            title: Text(companyPhone),
          ),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text(
              'Logout',
              style: TextStyle(color: Colors.red),
            ),
            onTap: onLogout,
          ),
        ],
      ),
    );
  }
}