import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../app_theme.dart';
import '../../widgets/onboarding_scaffold.dart';

class AllergiesScreen extends StatefulWidget {
  const AllergiesScreen({super.key});

  @override
  State<AllergiesScreen> createState() => _AllergiesScreenState();
}

class _AllergiesScreenState extends State<AllergiesScreen> {
  final Set<String> _selected = {};

  static const _allergies = [
    ('Gluten', Icons.grain_rounded),
    ('Dairy', Icons.local_drink_outlined),
    ('Eggs', Icons.egg_outlined),
    ('Peanuts', Icons.spa_outlined),
    ('Tree Nuts', Icons.park_outlined),
    ('Shellfish', Icons.set_meal_outlined),
    ('Soy', Icons.grass_outlined),
    ('Fish', Icons.phishing_outlined),
    ('Sesame', Icons.circle_outlined),
    ('None', Icons.check_circle_outline_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    return OnboardingScaffold(
      title: 'Do you have any allergies?',
      subtitle: 'Select all that apply',
      currentStep: 5,
      totalSteps: 7,
      onNext: () => Navigator.pushNamed(context, '/food-preferences'),
      child: ListView.separated(
        itemCount: _allergies.length,
        separatorBuilder: (context, index) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final (label, icon) = _allergies[index];
          final isSelected = _selected.contains(label);
          return GestureDetector(
            onTap: () {
              setState(() {
                if (label == 'None') {
                  _selected.clear();
                  _selected.add('None');
                } else {
                  _selected.remove('None');
                  if (isSelected) {
                    _selected.remove(label);
                  } else {
                    _selected.add(label);
                  }
                }
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
              decoration: BoxDecoration(
                color: isSelected ? kPrimaryGreen : kCardColor,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  Icon(
                    icon,
                    size: 22,
                    color: isSelected ? kWhite : kPrimaryGreen,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      label,
                      style: GoogleFonts.inter(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: isSelected ? kWhite : kDarkColor,
                      ),
                    ),
                  ),
                  Icon(
                    isSelected
                        ? Icons.check_box_rounded
                        : Icons.check_box_outline_blank_rounded,
                    color: isSelected ? kWhite : kGreyColor,
                    size: 22,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
