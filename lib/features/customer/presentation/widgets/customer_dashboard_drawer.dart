import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import 'package:mero_din_app/core/router/app_router.dart';

class CustomerDashboardDrawer extends StatefulWidget {
  final String companyName;
  final String companyAddress;
  final String companyPhone;
  final String customerName;
  final String cardNo;
  final int selectedIndex;
  final String? clientCode;
  final String? imageUrl;
  final String? loginPageName;

  const CustomerDashboardDrawer({
    super.key,
    required this.companyName,
    required this.companyAddress,
    required this.companyPhone,
    required this.customerName,
    required this.cardNo,
    this.selectedIndex = 0,
    this.clientCode,
    this.imageUrl,
    this.loginPageName,
  });

  @override
  State<CustomerDashboardDrawer> createState() =>
      _CustomerDashboardDrawerState();
}

class _CustomerDashboardDrawerState extends State<CustomerDashboardDrawer> {
  static const Color _primary = Color(0xFF2E7D32);
  static const Color _primaryDark = Color(0xFF1B5E20);
  static const Color _primaryLight = Color(0xFFE8F5E9);

  static const List<_DrawerItem> _items = [
    _DrawerItem(Icons.dashboard_outlined, Icons.dashboard, 'ड्यासबोर्ड', 0),
    _DrawerItem(
      Icons.receipt_long_outlined,
      Icons.receipt_long,
      'भुक्तानीको जानकारी',
      1,
    ),
    _DrawerItem(
      Icons.local_shipping_outlined,
      Icons.local_shipping,
      'फोहोर उठाउने गाडीहरु',
      2,
    ),
    _DrawerItem(
      Icons.recycling_outlined,
      Icons.recycling,
      'फोहोर संकलन अनुरोध',
      3,
    ),
    _DrawerItem(
      Icons.feedback_outlined,
      Icons.feedback,
      'प्रतिक्रिया / गुनासो',
      4,
    ),
  ];

  void _navigate(int index) {
    final router = context.router;

    // Close the drawer first.
    Navigator.pop(context);

    switch (index) {
      case 0:
        router.navigate(CustomerDashboardRoute());
        break;

      case 1:
        // TODO: Add PaymentInformationRoute()
        _showComingSoon('भुक्तानीको जानकारी');
        break;

      case 2:
        // TODO: Add WasteCollectionVehicleRoute()
        _showComingSoon('फोहोर उठाउने गाडीहरु');
        break;

      case 3:
        router.push(
          WasteCollectionRequestRoute(
            cardNo: widget.cardNo,
            companyName: widget.companyName,
            companyAddress: widget.companyAddress,
            companyPhone: widget.companyPhone,
            customerName: widget.customerName,
            selectedIndex: 3,
          ),
        );
        break;

      case 4:
        router.push(
          FeedbackRoute(
            clientCode: widget.clientCode,
            companyName: widget.companyName,
            companyAddress: widget.companyAddress,
            companyPhone: widget.companyPhone,
            customerName: widget.customerName,
            cardNo: widget.cardNo,
          ),
        );
        break;
    }
  }

  void _showComingSoon(String pageName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$pageName - Not done yet'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<void> _confirmLogout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        icon: const Icon(Icons.logout, color: Colors.red, size: 32),
        title: const Text('लगआउट गर्नुहुन्छ?'),
        content: const Text('के तपाईं साँच्चै लगआउट गर्न चाहनुहुन्छ?'),
        actionsAlignment: MainAxisAlignment.spaceEvenly,
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('रद्द गर्नुहोस्'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('लगआउट'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      context.router.replaceAll([NavigationBarRoute(initialIndex: 5)]);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Column(
        children: [
          _buildHeader(context),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              children: [for (final item in _items) _buildMenuItem(item)],
            ),
          ),
          const Divider(height: 1),
          _buildLogoutTile(),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(20, topPadding + 20, 20, 20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [_primary, _primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(topRight: Radius.circular(24)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: Colors.white,
                child: Text(
                  _initials(widget.customerName),
                  style: const TextStyle(
                    color: _primary,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.customerName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.credit_card,
                            size: 14,
                            color: Colors.white,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            'कार्ड नं: ${widget.cardNo}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),

          // Company info card
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.business, size: 16, color: Colors.white),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        widget.companyName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                _infoRow(Icons.location_on_outlined, widget.companyAddress),
                const SizedBox(height: 4),
                _infoRow(Icons.phone_outlined, widget.companyPhone),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 14, color: Colors.white70),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Menu item
  // ---------------------------------------------------------------------------
  Widget _buildMenuItem(_DrawerItem item) {
    final isSelected = widget.selectedIndex == item.index;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Material(
        color: isSelected ? _primaryLight : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => _navigate(item.index),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            child: Row(
              children: [
                Icon(
                  isSelected ? item.selectedIcon : item.icon,
                  color: isSelected ? _primary : Colors.grey.shade700,
                  size: 24,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    item.title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.w500,
                      color: isSelected ? _primaryDark : Colors.black87,
                    ),
                  ),
                ),
                if (isSelected)
                  Container(
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      color: _primary,
                      shape: BoxShape.circle,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Logout
  // ---------------------------------------------------------------------------
  Widget _buildLogoutTile() {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Material(
          color: Colors.red.withOpacity(0.08),
          borderRadius: BorderRadius.circular(12),
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: _confirmLogout,
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 14, vertical: 13),
              child: Row(
                children: [
                  Icon(Icons.logout, color: Colors.red),
                  SizedBox(width: 16),
                  Text(
                    'लगआउट',
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _initials(String name) {
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first.characters.first.toUpperCase();
    return (parts.first.characters.first + parts.last.characters.first)
        .toUpperCase();
  }
}

class _DrawerItem {
  final IconData icon;
  final IconData selectedIcon;
  final String title;
  final int index;

  const _DrawerItem(this.icon, this.selectedIcon, this.title, this.index);
}
