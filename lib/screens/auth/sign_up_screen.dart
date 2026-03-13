import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../app_theme.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/primary_button.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: kCardColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.arrow_back_ios_new, size: 16, color: kDarkColor),
                ),
              ),
              const SizedBox(height: 28),
              Text(
                'Create An Account',
                style: GoogleFonts.inter(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  color: kDarkColor,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Fill in your details to get started',
                style: GoogleFonts.inter(fontSize: 14, color: kGreyColor),
              ),
              const SizedBox(height: 28),
              Row(
                children: const [
                  Expanded(child: CustomTextField(hint: 'First name')),
                  SizedBox(width: 12),
                  Expanded(child: CustomTextField(hint: 'Last name')),
                ],
              ),
              const SizedBox(height: 14),
              const CustomTextField(hint: 'Email address', keyboardType: TextInputType.emailAddress),
              const SizedBox(height: 14),
              const CustomTextField(hint: 'Password', isPassword: true),
              const SizedBox(height: 24),
              PrimaryButton(
                label: 'Sign up',
                onTap: () => Navigator.pushNamed(context, '/gender'),
              ),
              const SizedBox(height: 24),
              _divider(),
              const SizedBox(height: 24),
              _googleButton(),
              const SizedBox(height: 24),
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Already have an account? ',
                      style: GoogleFonts.inter(fontSize: 14, color: kGreyColor),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Text(
                        'Sign in',
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          color: kPrimaryGreen,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _divider() {
    return Row(
      children: [
        const Expanded(child: Divider(color: kLightGrey)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'Or sign up with',
            style: GoogleFonts.inter(fontSize: 13, color: kGreyColor),
          ),
        ),
        const Expanded(child: Divider(color: kLightGrey)),
      ],
    );
  }

  Widget _googleButton() {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: OutlinedButton(
        onPressed: () {},
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: kLightGrey, width: 1.5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.g_mobiledata_rounded, size: 26, color: Color(0xFF4285F4)),
            const SizedBox(width: 10),
            Text(
              'Continue with Google',
              style: GoogleFonts.inter(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: kDarkColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
