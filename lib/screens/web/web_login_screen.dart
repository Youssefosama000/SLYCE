import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../app_theme.dart';

class WebLoginScreen extends StatefulWidget {
  const WebLoginScreen({super.key});

  @override
  State<WebLoginScreen> createState() => _WebLoginScreenState();
}

class _WebLoginScreenState extends State<WebLoginScreen> {
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _obscure = true;
  bool _loading = false;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  void _signIn() async {
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;
    setState(() => _loading = false);
    Navigator.pushReplacementNamed(context, '/web-dashboard');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgColor,
      body: Row(
        children: [
          // Left panel – branding
          Expanded(
            child: Container(
              color: kDarkColor,
              padding: const EdgeInsets.all(60),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Slyce', style: GoogleFonts.inter(color: kPrimaryGreen, fontSize: 24, fontWeight: FontWeight.w800)),
                  const Spacer(),
                  Text.rich(
                    TextSpan(children: [
                      TextSpan(
                        text: 'Manage your restaurant\nwith ',
                        style: GoogleFonts.inter(fontSize: 36, fontWeight: FontWeight.w700, color: kWhite, height: 1.2),
                      ),
                      TextSpan(
                        text: 'confidence.',
                        style: GoogleFonts.inter(fontSize: 36, fontWeight: FontWeight.w700, color: kPrimaryGreen, height: 1.2),
                      ),
                    ]),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Orders, menu, analytics — all in one place.',
                    style: GoogleFonts.inter(fontSize: 16, color: Colors.white54, height: 1.6),
                  ),
                  const Spacer(),
                  _TestimonialCard(),
                ],
              ),
            ),
          ),
          // Right panel – form
          Expanded(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(48),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Welcome back', style: GoogleFonts.inter(fontSize: 28, fontWeight: FontWeight.w700, color: kDarkColor)),
                      const SizedBox(height: 6),
                      Text('Sign in to your restaurant dashboard', style: GoogleFonts.inter(fontSize: 15, color: kGreyColor)),
                      const SizedBox(height: 40),
                      _label('Email address'),
                      const SizedBox(height: 8),
                      _field(
                        controller: _emailCtrl,
                        hint: 'restaurant@example.com',
                        prefixIcon: Icons.email_outlined,
                        keyboardType: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 20),
                      _label('Password'),
                      const SizedBox(height: 8),
                      _field(
                        controller: _passCtrl,
                        hint: '••••••••',
                        prefixIcon: Icons.lock_outline,
                        obscure: _obscure,
                        suffix: IconButton(
                          icon: Icon(_obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined, color: kGreyColor, size: 20),
                          onPressed: () => setState(() => _obscure = !_obscure),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {},
                          child: Text('Forgot password?', style: GoogleFonts.inter(color: kPrimaryGreen, fontSize: 13)),
                        ),
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: _loading ? null : _signIn,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: kPrimaryGreen,
                            foregroundColor: kWhite,
                            elevation: 0,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          child: _loading
                              ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: kWhite, strokeWidth: 2))
                              : Text('Sign In', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600)),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          const Expanded(child: Divider()),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Text('or', style: GoogleFonts.inter(color: kGreyColor, fontSize: 13)),
                          ),
                          const Expanded(child: Divider()),
                        ],
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: OutlinedButton.icon(
                          onPressed: _signIn,
                          icon: const Icon(Icons.g_mobiledata, size: 22, color: kDarkColor),
                          label: Text('Continue with Google', style: GoogleFonts.inter(fontSize: 14, color: kDarkColor)),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: kLightGrey),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),
                      Center(
                        child: Text.rich(
                          TextSpan(children: [
                            TextSpan(text: "Don't have an account? ", style: GoogleFonts.inter(color: kGreyColor, fontSize: 13)),
                            WidgetSpan(
                              child: GestureDetector(
                                onTap: () {},
                                child: Text('Sign up', style: GoogleFonts.inter(color: kPrimaryGreen, fontSize: 13, fontWeight: FontWeight.w600)),
                              ),
                            ),
                          ]),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _label(String text) => Text(text, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500, color: kDarkColor));

  Widget _field({
    required TextEditingController controller,
    required String hint,
    required IconData prefixIcon,
    TextInputType? keyboardType,
    bool obscure = false,
    Widget? suffix,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscure,
      style: GoogleFonts.inter(fontSize: 14, color: kDarkColor),
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(prefixIcon, color: kGreyColor, size: 18),
        suffixIcon: suffix,
      ),
    );
  }
}

// ─── Testimonial Card ─────────────────────────────────────────────────────────

class _TestimonialCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '"Slyce helped us grow our delivery revenue by 40% in just three months."',
            style: GoogleFonts.inter(color: Colors.white70, fontSize: 14, height: 1.6, fontStyle: FontStyle.italic),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              CircleAvatar(backgroundColor: kPrimaryGreen, radius: 18, child: Text('A', style: GoogleFonts.inter(color: kWhite, fontWeight: FontWeight.w700))),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Admin', style: GoogleFonts.inter(color: kWhite, fontSize: 13, fontWeight: FontWeight.w600)),
                  Text('Slyce Administrator', style: GoogleFonts.inter(color: Colors.white38, fontSize: 12)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
