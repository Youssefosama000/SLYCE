import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../app_theme.dart';
import 'addresses_screen.dart';
import 'weight_history_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgColor,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            const SizedBox(height: 8),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                children: [
                  _ProfileItem(
                    icon: Icons.location_on_outlined,
                    label: 'My Addresses',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const AddressesScreen()),
                    ),
                  ),
                  _ProfileItem(
                    icon: Icons.receipt_long_outlined,
                    label: 'Your Orders',
                    onTap: () {},
                  ),
                  _ProfileItem(
                    icon: Icons.repeat_rounded,
                    label: 'Your Subscriptions',
                    onTap: () {},
                  ),
                  _ProfileItem(
                    icon: Icons.monitor_weight_outlined,
                    label: 'Weight History',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const WeightHistoryScreen()),
                    ),
                  ),
                  _ProfileItem(
                    icon: Icons.language_outlined,
                    label: 'Language',
                    onTap: () {},
                  ),
                  const SizedBox(height: 24),
                  _ProfileItem(
                    icon: Icons.logout_rounded,
                    label: 'Sign Out',
                    color: Colors.redAccent,
                    onTap: () => Navigator.pushNamedAndRemoveUntil(
                      context,
                      '/sign-in',
                      (_) => false,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 12),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: kPrimaryGreen,
              shape: BoxShape.circle,
              border: Border.all(color: kDarkGreen, width: 2),
            ),
            child: const Center(
              child: Text(
                'LJ',
                style: TextStyle(
                  color: kWhite,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Long John-Doe',
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: kDarkColor,
                  ),
                ),
                Text(
                  'longjohn@email.com',
                  style: GoogleFonts.inter(fontSize: 13, color: kGreyColor),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {},
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: kCardColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.settings_outlined, color: kDarkColor, size: 20),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? color;

  const _ProfileItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final itemColor = color ?? kDarkColor;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: kCardColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Icon(icon, color: itemColor, size: 22),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: GoogleFonts.inter(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: itemColor,
                ),
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: color != null ? color!.withValues(alpha: 0.5) : kGreyColor,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
