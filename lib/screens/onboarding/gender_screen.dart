import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../app_theme.dart';
import '../../widgets/onboarding_scaffold.dart';

class GenderScreen extends StatefulWidget {
  const GenderScreen({super.key});

  @override
  State<GenderScreen> createState() => _GenderScreenState();
}

class _GenderScreenState extends State<GenderScreen> {
  String? _selected;

  @override
  Widget build(BuildContext context) {
    return OnboardingScaffold(
      title: 'Select Your Gender',
      subtitle: 'This helps us personalize your plan',
      currentStep: 1,
      totalSteps: 7,
      onNext: () {
        if (_selected != null) Navigator.pushNamed(context, '/weight');
      },
      child: Row(
        children: [
          Expanded(child: _genderCard('Male', Icons.male_rounded)),
          const SizedBox(width: 16),
          Expanded(child: _genderCard('Female', Icons.female_rounded)),
        ],
      ),
    );
  }

  Widget _genderCard(String label, IconData icon) {
    final isSelected = _selected == label;
    return GestureDetector(
      onTap: () => setState(() => _selected = label),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 160,
        decoration: BoxDecoration(
          color: isSelected ? kPrimaryGreen : kCardColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? kPrimaryGreen : Colors.transparent,
            width: 2,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: isSelected ? kWhite.withValues(alpha: 0.2) : kBgColor,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 36,
                color: isSelected ? kWhite : kPrimaryGreen,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: isSelected ? kWhite : kDarkColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
