import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../app_theme.dart';
import '../../widgets/onboarding_scaffold.dart';

class FoodPreferencesScreen extends StatefulWidget {
  const FoodPreferencesScreen({super.key});

  @override
  State<FoodPreferencesScreen> createState() => _FoodPreferencesScreenState();
}

class _FoodPreferencesScreenState extends State<FoodPreferencesScreen> {
  final Set<String> _selected = {};

  static const _foods = [
    ('Chicken', Icons.set_meal_rounded),
    ('Beef', Icons.lunch_dining_rounded),
    ('Pork', Icons.kebab_dining_rounded),
    ('Fish', Icons.phishing_rounded),
    ('Seafood', Icons.water_rounded),
    ('Eggs', Icons.egg_rounded),
    ('Vegetables', Icons.eco_rounded),
    ('Fruits', Icons.apple_rounded),
    ('Grains', Icons.grain_rounded),
    ('Legumes', Icons.spa_rounded),
    ('Dairy', Icons.local_drink_rounded),
    ('Nuts & Seeds', Icons.park_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    return OnboardingScaffold(
      title: 'What foods do you prefer?',
      subtitle: 'Select all that you enjoy eating',
      currentStep: 6,
      totalSteps: 7,
      onNext: () => Navigator.pushNamed(context, '/plan'),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 2.2,
        ),
        itemCount: _foods.length,
        itemBuilder: (context, index) {
          final (label, icon) = _foods[index];
          final isSelected = _selected.contains(label);
          return GestureDetector(
            onTap: () {
              setState(() {
                if (isSelected) {
                  _selected.remove(label);
                } else {
                  _selected.add(label);
                }
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected ? kPrimaryGreen : kCardColor,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  Icon(
                    icon,
                    size: 20,
                    color: isSelected ? kWhite : kPrimaryGreen,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      label,
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: isSelected ? kWhite : kDarkColor,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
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
