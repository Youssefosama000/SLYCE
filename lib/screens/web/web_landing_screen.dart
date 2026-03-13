import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../app_theme.dart';

class WebLandingScreen extends StatelessWidget {
  const WebLandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgColor,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _NavBar(),
            _HeroSection(),
            _StatsBar(),
            _FeaturesSection(),
            _CtaBanner(),
            _Footer(),
          ],
        ),
      ),
    );
  }
}

// ─── Nav Bar ────────────────────────────────────────────────────────────────

class _NavBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      color: kDarkColor,
      padding: const EdgeInsets.symmetric(horizontal: 64),
      child: Row(
        children: [
          Text(
            'Slyce',
            style: GoogleFonts.inter(
              color: kPrimaryGreen,
              fontSize: 22,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
          const Spacer(),
          _link('Features'),
          _link('Pricing'),
          _link('About'),
          const SizedBox(width: 32),
          OutlinedButton(
            onPressed: () => Navigator.pushNamed(context, '/web-login'),
            style: OutlinedButton.styleFrom(
              foregroundColor: kWhite,
              side: const BorderSide(color: Colors.white38),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            ),
            child: Text('Sign In', style: GoogleFonts.inter(fontSize: 14)),
          ),
          const SizedBox(width: 10),
          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/web-login'),
            style: ElevatedButton.styleFrom(
              backgroundColor: kPrimaryGreen,
              foregroundColor: kWhite,
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            ),
            child: Text('Get Started', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  Widget _link(String label) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Text(label, style: GoogleFonts.inter(color: Colors.white70, fontSize: 14)),
      );
}

// ─── Hero Section ────────────────────────────────────────────────────────────

class _HeroSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: kDarkColor,
      padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 72),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Left text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: kPrimaryGreen.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: kPrimaryGreen.withValues(alpha: 0.4)),
                  ),
                  child: Text(
                    'Restaurant Partner Portal',
                    style: GoogleFonts.inter(color: kPrimaryGreen, fontSize: 13, fontWeight: FontWeight.w500),
                  ),
                ),
                const SizedBox(height: 24),
                Text.rich(
                  TextSpan(children: [
                    TextSpan(
                      text: 'Fuel more goals,\ngrow your ',
                      style: GoogleFonts.inter(
                        fontSize: 48,
                        fontWeight: FontWeight.w700,
                        color: kWhite,
                        height: 1.15,
                      ),
                    ),
                    TextSpan(
                      text: 'profits',
                      style: GoogleFonts.inter(
                        fontSize: 48,
                        fontWeight: FontWeight.w700,
                        color: kPrimaryGreen,
                        height: 1.15,
                      ),
                    ),
                  ]),
                ),
                const SizedBox(height: 20),
                Text(
                  'The platform connecting health-conscious customers\nwith restaurants that care. Manage your menu,\ntrack orders, and grow your business.',
                  style: GoogleFonts.inter(fontSize: 16, color: Colors.white54, height: 1.7),
                ),
                const SizedBox(height: 36),
                Row(
                  children: [
                    ElevatedButton(
                      onPressed: () => Navigator.pushNamed(context, '/web-login'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kPrimaryGreen,
                        foregroundColor: kWhite,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 18),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: Text('Join as a Restaurant', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600)),
                    ),
                    const SizedBox(width: 16),
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.play_circle_outline, color: Colors.white54, size: 20),
                      label: Text('Watch Demo', style: GoogleFonts.inter(color: Colors.white54, fontSize: 14)),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 60),
          // Right image
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.network(
                'https://images.unsplash.com/photo-1526367790999-0150786686a2?w=700',
                height: 420,
                fit: BoxFit.cover,
                errorBuilder: (_, e, s) => Container(
                  height: 420,
                  decoration: BoxDecoration(
                    color: kDarkGreen.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(Icons.delivery_dining, size: 100, color: kPrimaryGreen),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Stats Bar ───────────────────────────────────────────────────────────────

class _StatsBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: kPrimaryGreen,
      padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 80),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: const [
          _StatItem(value: '2,400+', label: 'Restaurant Partners'),
          _StatItem(value: '180K+', label: 'Monthly Orders'),
          _StatItem(value: '4.8★', label: 'Average Rating'),
          _StatItem(value: '94%', label: 'On-time Delivery'),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  const _StatItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: GoogleFonts.inter(fontSize: 28, fontWeight: FontWeight.w700, color: kWhite)),
        const SizedBox(height: 4),
        Text(label, style: GoogleFonts.inter(fontSize: 13, color: Colors.white70)),
      ],
    );
  }
}

// ─── Features Section ────────────────────────────────────────────────────────

class _FeaturesSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    const features = [
      (Icons.dashboard_outlined, 'Smart Dashboard', 'Real-time insights on orders, revenue, and customer behavior all in one place.'),
      (Icons.restaurant_menu_outlined, 'Menu Management', 'Easily add, update, and organize your menu items with nutrition info and pricing.'),
      (Icons.local_shipping_outlined, 'Order Tracking', 'Monitor every order live, from placement to delivery, with full history access.'),
      (Icons.bar_chart_outlined, 'Revenue Analytics', 'Track your earnings with beautiful charts and exportable reports.'),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 72),
      child: Column(
        children: [
          Text(
            'Everything you need to succeed',
            style: GoogleFonts.inter(fontSize: 32, fontWeight: FontWeight.w700, color: kDarkColor),
          ),
          const SizedBox(height: 10),
          Text(
            'One platform to manage your restaurant, grow your customer base, and track your success.',
            style: GoogleFonts.inter(fontSize: 16, color: kGreyColor),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 52),
          GridView.count(
            crossAxisCount: 4,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 24,
            mainAxisSpacing: 24,
            childAspectRatio: 0.85,
            children: features
                .map((f) => _FeatureCard(icon: f.$1, title: f.$2, description: f.$3))
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  const _FeatureCard({required this.icon, required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 12, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: kPrimaryGreen.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: kPrimaryGreen, size: 24),
          ),
          const SizedBox(height: 20),
          Text(title, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: kDarkColor)),
          const SizedBox(height: 10),
          Text(description, style: GoogleFonts.inter(fontSize: 14, color: kGreyColor, height: 1.6)),
        ],
      ),
    );
  }
}

// ─── CTA Banner ──────────────────────────────────────────────────────────────

class _CtaBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 80, vertical: 16),
      padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 52),
      decoration: BoxDecoration(
        color: kDarkColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Ready to grow your restaurant?', style: GoogleFonts.inter(fontSize: 28, fontWeight: FontWeight.w700, color: kWhite)),
                const SizedBox(height: 10),
                Text('Join thousands of restaurants already on Slyce.', style: GoogleFonts.inter(fontSize: 15, color: Colors.white54)),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/web-login'),
            style: ElevatedButton.styleFrom(
              backgroundColor: kPrimaryGreen,
              foregroundColor: kWhite,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 18),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: Text('Get Started Free', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}

// ─── Footer ──────────────────────────────────────────────────────────────────

class _Footer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: kDarkColor,
      padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 32),
      child: Row(
        children: [
          Text('Slyce', style: GoogleFonts.inter(color: kPrimaryGreen, fontSize: 18, fontWeight: FontWeight.w800)),
          const Spacer(),
          Text('© 2025 Slyce. All rights reserved.', style: GoogleFonts.inter(color: Colors.white38, fontSize: 13)),
        ],
      ),
    );
  }
}
