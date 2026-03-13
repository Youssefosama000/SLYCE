import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../app_theme.dart';
import '../../models/menu_item.dart';
import '../../models/restaurant.dart';
import '../../providers/cart_provider.dart';

class ItemDetailScreen extends StatefulWidget {
  final MenuItem item;
  final Restaurant restaurant;
  const ItemDetailScreen({super.key, required this.item, required this.restaurant});

  @override
  State<ItemDetailScreen> createState() => _ItemDetailScreenState();
}

class _ItemDetailScreenState extends State<ItemDetailScreen> {
  late String _selectedPortion;
  final Set<String> _selectedExtras = {};
  int _quantity = 1;

  @override
  void initState() {
    super.initState();
    _selectedPortion = widget.item.portions.first;
  }

  double get _total {
    final extrasTotal = widget.item.extras
        .where((e) => _selectedExtras.contains(e.id))
        .fold(0.0, (s, e) => s + e.price);
    return (widget.item.price + extrasTotal) * _quantity;
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    return Scaffold(
      backgroundColor: kBgColor,
      body: CustomScrollView(
        slivers: [
          _buildImageAppBar(context),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTitleRow(item),
                  const SizedBox(height: 16),
                  _buildPortionPicker(item),
                  if (item.extras.isNotEmpty) ...[
                    const SizedBox(height: 20),
                    _buildExtras(item),
                  ],
                  const SizedBox(height: 20),
                  _buildNutrition(item),
                  const SizedBox(height: 20),
                  _buildIngredients(item),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomSheet: _buildBottomBar(context),
    );
  }

  Widget _buildImageAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 260,
      pinned: true,
      backgroundColor: kBgColor,
      leading: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Container(
          margin: const EdgeInsets.all(8),
          decoration: const BoxDecoration(color: kWhite, shape: BoxShape.circle),
          child: const Icon(Icons.arrow_back, color: kDarkColor, size: 20),
        ),
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: Image.network(
          widget.item.imageUrl,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => Container(color: kLightGrey),
        ),
      ),
    );
  }

  Widget _buildTitleRow(MenuItem item) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            item.name,
            style: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: kDarkColor,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Row(
          children: [
            GestureDetector(
              onTap: () => setState(() {
                if (_quantity > 1) _quantity--;
              }),
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: kCardColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.remove, size: 16, color: kDarkColor),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                '$_quantity',
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: kDarkColor,
                ),
              ),
            ),
            GestureDetector(
              onTap: () => setState(() => _quantity++),
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: kPrimaryGreen,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.add, size: 16, color: kWhite),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPortionPicker(MenuItem item) {
    if (item.portions.length <= 1) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Pick your portion',
          style: GoogleFonts.inter(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: kDarkColor,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: item.portions.map((p) {
            final selected = p == _selectedPortion;
            return Padding(
              padding: const EdgeInsets.only(right: 10),
              child: GestureDetector(
                onTap: () => setState(() => _selectedPortion = p),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 160),
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                  decoration: BoxDecoration(
                    color: selected ? kPrimaryGreen : kCardColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    p,
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: selected ? kWhite : kDarkColor,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildExtras(MenuItem item) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Add Extras',
          style: GoogleFonts.inter(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: kDarkColor,
          ),
        ),
        const SizedBox(height: 10),
        ...item.extras.map((extra) {
          final selected = _selectedExtras.contains(extra.id);
          return GestureDetector(
            onTap: () => setState(() {
              if (selected) {
                _selectedExtras.remove(extra.id);
              } else {
                _selectedExtras.add(extra.id);
              }
            }),
            child: Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: kCardColor,
                borderRadius: BorderRadius.circular(12),
                border: selected
                    ? Border.all(color: kPrimaryGreen, width: 1.5)
                    : null,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      extra.name,
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        color: kDarkColor,
                      ),
                    ),
                  ),
                  Text(
                    '+${extra.price.toInt()} EGP',
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: kGreyColor,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      color: selected ? kPrimaryGreen : Colors.transparent,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: selected ? kPrimaryGreen : kLightGrey,
                        width: 1.5,
                      ),
                    ),
                    child: selected
                        ? const Icon(Icons.check, size: 13, color: kWhite)
                        : null,
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildNutrition(MenuItem item) {
    final n = item.nutrition;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Nutrition Info',
          style: GoogleFonts.inter(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: kDarkColor,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: kCardColor,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              _CalorieRing(calories: n.calories),
              const SizedBox(width: 24),
              Expanded(
                child: Column(
                  children: [
                    _NutrientBar(label: 'Protein', value: n.protein, max: 60, color: const Color(0xFF4CAF50)),
                    const SizedBox(height: 8),
                    _NutrientBar(label: 'Fats', value: n.fats, max: 50, color: const Color(0xFFFF9800)),
                    const SizedBox(height: 8),
                    _NutrientBar(label: 'Carbs', value: n.carbs, max: 100, color: const Color(0xFFE53935)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildIngredients(MenuItem item) {
    if (item.ingredients.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Ingredients',
          style: GoogleFonts.inter(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: kDarkColor,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: item.ingredients
              .map(
                (ing) => Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: kCardColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${ing.name} (${ing.amount})',
                    style: GoogleFonts.inter(fontSize: 12, color: kDarkColor),
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }

  Widget _buildBottomBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 28),
      decoration: const BoxDecoration(
        color: kBgColor,
        boxShadow: [
          BoxShadow(color: Color(0x14000000), blurRadius: 16, offset: Offset(0, -4)),
        ],
      ),
      child: Row(
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Total amount',
                style: GoogleFonts.inter(fontSize: 11, color: kGreyColor),
              ),
              Text(
                '${_total.toInt()} EGP',
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: kDarkColor,
                ),
              ),
            ],
          ),
          const SizedBox(width: 20),
          Expanded(
            child: GestureDetector(
              onTap: () {
                final cart = context.read<CartProvider>();
                final selectedExtraItems = widget.item.extras
                    .where((e) => _selectedExtras.contains(e.id))
                    .toList();
                cart.addItem(
                  menuItem: widget.item,
                  restaurant: widget.restaurant,
                  selectedPortion: _selectedPortion,
                  selectedExtras: selectedExtraItems,
                  quantity: _quantity,
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Added to cart!',
                      style: GoogleFonts.inter(color: kWhite),
                    ),
                    backgroundColor: kPrimaryGreen,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    duration: const Duration(seconds: 2),
                  ),
                );
                Navigator.pop(context);
              },
              child: Container(
                height: 52,
                decoration: BoxDecoration(
                  color: kPrimaryGreen,
                  borderRadius: BorderRadius.circular(16),
                ),
                alignment: Alignment.center,
                child: Text(
                  'Add To Cart',
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: kWhite,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CalorieRing extends StatelessWidget {
  final int calories;
  const _CalorieRing({required this.calories});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 80,
      height: 80,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: 80,
            height: 80,
            child: CircularProgressIndicator(
              value: (calories / 800).clamp(0.0, 1.0),
              strokeWidth: 8,
              backgroundColor: kLightGrey,
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFE53935)),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '$calories',
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: kDarkColor,
                ),
              ),
              Text(
                'kcal',
                style: GoogleFonts.inter(fontSize: 11, color: kGreyColor),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _NutrientBar extends StatelessWidget {
  final String label;
  final double value;
  final double max;
  final Color color;

  const _NutrientBar({
    required this.label,
    required this.value,
    required this.max,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 46,
          child: Text(
            label,
            style: GoogleFonts.inter(fontSize: 11, color: kGreyColor),
          ),
        ),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: (value / max).clamp(0.0, 1.0),
              backgroundColor: kLightGrey,
              valueColor: AlwaysStoppedAnimation<Color>(color),
              minHeight: 6,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          '${value.toInt()}g',
          style: GoogleFonts.inter(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: kDarkColor,
          ),
        ),
      ],
    );
  }
}
