import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../app_theme.dart';
import 'pages/overview_page.dart';
import 'pages/orders_page.dart';
import 'pages/menu_page.dart';

class WebDashboardShell extends StatefulWidget {
  const WebDashboardShell({super.key});

  @override
  State<WebDashboardShell> createState() => _WebDashboardShellState();
}

class _WebDashboardShellState extends State<WebDashboardShell> {
  int _selectedIndex = 0;

  final List<_NavItem> _navItems = const [
    _NavItem(icon: Icons.grid_view_rounded, label: 'Dashboard'),
    _NavItem(icon: Icons.receipt_long_outlined, label: 'Orders'),
    _NavItem(icon: Icons.restaurant_menu_outlined, label: 'Menu'),
    _NavItem(icon: Icons.bar_chart_outlined, label: 'Analytics'),
    _NavItem(icon: Icons.reviews_outlined, label: 'Reviews'),
    _NavItem(icon: Icons.settings_outlined, label: 'Settings'),
  ];

  Widget _currentPage() {
    switch (_selectedIndex) {
      case 0:
        return const OverviewPage();
      case 1:
        return const OrdersPage();
      case 2:
        return const MenuPage();
      default:
        return _PlaceholderPage(label: _navItems[_selectedIndex].label);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgColor,
      body: Row(
        children: [
          _Sidebar(
            items: _navItems,
            selectedIndex: _selectedIndex,
            onSelect: (i) => setState(() => _selectedIndex = i),
            onLogout: () => Navigator.pushReplacementNamed(context, '/web-landing'),
          ),
          Expanded(
            child: Column(
              children: [
                _TopBar(pageTitle: _navItems[_selectedIndex].label),
                Expanded(child: _currentPage()),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Sidebar ──────────────────────────────────────────────────────────────────

class _Sidebar extends StatelessWidget {
  final List<_NavItem> items;
  final int selectedIndex;
  final ValueChanged<int> onSelect;
  final VoidCallback onLogout;

  const _Sidebar({
    required this.items,
    required this.selectedIndex,
    required this.onSelect,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      decoration: const BoxDecoration(
        color: kWhite,
        border: Border(right: BorderSide(color: kLightGrey, width: 1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Logo
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 8),
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(color: kPrimaryGreen, borderRadius: BorderRadius.circular(8)),
                  child: const Icon(Icons.local_dining, color: kWhite, size: 18),
                ),
                const SizedBox(width: 10),
                Text('Slyce', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w800, color: kDarkColor)),
                const SizedBox(width: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(color: kPrimaryGreen.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(4)),
                  child: Text('PRO', style: GoogleFonts.inter(fontSize: 9, fontWeight: FontWeight.w700, color: kPrimaryGreen)),
                ),
              ],
            ),
          ),
          const Divider(color: kLightGrey, height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
            child: Text('MAIN MENU', style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w600, color: kGreyColor, letterSpacing: 1.2)),
          ),
          // Nav items (first 5)
          ...List.generate(5, (i) => _SidebarItem(
                item: items[i],
                selected: selectedIndex == i,
                onTap: () => onSelect(i),
              )),
          const Spacer(),
          const Divider(color: kLightGrey),
          _SidebarItem(
            item: items[5],
            selected: selectedIndex == 5,
            onTap: () => onSelect(5),
          ),
          // Restaurant info
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: kPrimaryGreen.withValues(alpha: 0.15),
                  child: Text('S', style: GoogleFonts.inter(color: kPrimaryGreen, fontWeight: FontWeight.w700, fontSize: 14)),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Slyce', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: kDarkColor), overflow: TextOverflow.ellipsis),
                      Text('admin@slyce.com', style: GoogleFonts.inter(fontSize: 11, color: kGreyColor), overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: onLogout,
                  child: const Icon(Icons.logout_outlined, size: 18, color: kGreyColor),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SidebarItem extends StatelessWidget {
  final _NavItem item;
  final bool selected;
  final VoidCallback onTap;

  const _SidebarItem({required this.item, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? kPrimaryGreen.withValues(alpha: 0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Icon(item.icon, size: 18, color: selected ? kPrimaryGreen : kGreyColor),
            const SizedBox(width: 12),
            Text(
              item.label,
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                color: selected ? kPrimaryGreen : kGreyColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Top Bar ──────────────────────────────────────────────────────────────────

class _TopBar extends StatelessWidget {
  final String pageTitle;
  const _TopBar({required this.pageTitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(horizontal: 28),
      decoration: const BoxDecoration(
        color: kWhite,
        border: Border(bottom: BorderSide(color: kLightGrey)),
      ),
      child: Row(
        children: [
          Text(pageTitle, style: GoogleFonts.inter(fontSize: 17, fontWeight: FontWeight.w600, color: kDarkColor)),
          const Spacer(),
          // Search
          Container(
            width: 220,
            height: 36,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: kBgColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                const Icon(Icons.search, size: 16, color: kGreyColor),
                const SizedBox(width: 8),
                Text('Search...', style: GoogleFonts.inter(fontSize: 13, color: kGreyColor)),
              ],
            ),
          ),
          const SizedBox(width: 16),
          // Notification
          Stack(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(color: kBgColor, borderRadius: BorderRadius.circular(10)),
                child: const Icon(Icons.notifications_outlined, size: 18, color: kGreyColor),
              ),
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                ),
              ),
            ],
          ),
          const SizedBox(width: 12),
          CircleAvatar(
            radius: 17,
            backgroundColor: kPrimaryGreen.withValues(alpha: 0.15),
            child: Text('P', style: GoogleFonts.inter(color: kPrimaryGreen, fontWeight: FontWeight.w700, fontSize: 13)),
          ),
        ],
      ),
    );
  }
}

// ─── Placeholder ──────────────────────────────────────────────────────────────

class _PlaceholderPage extends StatelessWidget {
  final String label;
  const _PlaceholderPage({required this.label});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.construction_outlined, size: 56, color: kLightGrey),
          const SizedBox(height: 16),
          Text('$label coming soon', style: GoogleFonts.inter(fontSize: 18, color: kGreyColor)),
        ],
      ),
    );
  }
}

// ─── Data class ───────────────────────────────────────────────────────────────

class _NavItem {
  final IconData icon;
  final String label;
  const _NavItem({required this.icon, required this.label});
}
