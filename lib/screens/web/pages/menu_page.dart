import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../app_theme.dart';
import '../../../data/mock_data.dart';
import '../../../models/menu_item.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  MenuItem? _selectedItem;
  bool _showNewMealForm = false;

  final _restaurant = mockRestaurants.first;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Left: menu list
        SizedBox(
          width: 320,
          child: Container(
            decoration: const BoxDecoration(
              color: kWhite,
              border: Border(right: BorderSide(color: kLightGrey)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
                  child: Row(
                    children: [
                      Text('Menu Items', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: kDarkColor)),
                      const Spacer(),
                      ElevatedButton.icon(
                        onPressed: () => setState(() { _showNewMealForm = true; _selectedItem = null; }),
                        icon: const Icon(Icons.add, size: 16),
                        label: const Text('New Meal'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kPrimaryGreen,
                          foregroundColor: kWhite,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          textStyle: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500),
                        ),
                      ),
                    ],
                  ),
                ),
                // Search
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: Container(
                    height: 38,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(color: kBgColor, borderRadius: BorderRadius.circular(10)),
                    child: Row(
                      children: [
                        const Icon(Icons.search, size: 16, color: kGreyColor),
                        const SizedBox(width: 8),
                        Text('Search menu...', style: GoogleFonts.inter(fontSize: 13, color: kGreyColor)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                // Category chips
                SizedBox(
                  height: 36,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: _restaurant.categories
                        .map((c) => Padding(
                              padding: const EdgeInsets.only(right: 6),
                              child: Chip(
                                label: Text(c, style: GoogleFonts.inter(fontSize: 11, color: kDarkColor)),
                                backgroundColor: kBgColor,
                                side: BorderSide.none,
                                padding: EdgeInsets.zero,
                                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
                            ))
                        .toList(),
                  ),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: ListView.builder(
                    itemCount: _restaurant.menu.length,
                    itemBuilder: (_, i) {
                      final item = _restaurant.menu[i];
                      final selected = _selectedItem?.id == item.id;
                      return _MenuListTile(
                        item: item,
                        selected: selected,
                        onTap: () => setState(() { _selectedItem = item; _showNewMealForm = false; }),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        // Right: detail / new meal form
        Expanded(
          child: _showNewMealForm
              ? const _NewMealForm()
              : _selectedItem != null
                  ? _MealDetail(item: _selectedItem!)
                  : _EmptyState(),
        ),
      ],
    );
  }
}

// ─── Menu List Tile ───────────────────────────────────────────────────────────

class _MenuListTile extends StatelessWidget {
  final MenuItem item;
  final bool selected;
  final VoidCallback onTap;
  const _MenuListTile({required this.item, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: selected ? kPrimaryGreen.withValues(alpha: 0.08) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: selected ? kPrimaryGreen.withValues(alpha: 0.3) : Colors.transparent),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(item.imageUrl, width: 52, height: 52, fit: BoxFit.cover,
                  errorBuilder: (_, e, s) => Container(width: 52, height: 52, color: kCardColor, child: const Icon(Icons.fastfood, color: kGreyColor))),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.name, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: kDarkColor), maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 3),
                  Text(item.category, style: GoogleFonts.inter(fontSize: 11, color: kGreyColor)),
                  const SizedBox(height: 3),
                  Text('EGP ${item.price.toStringAsFixed(0)}', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: kPrimaryGreen)),
                ],
              ),
            ),
            Column(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(color: Color(0xFF10B981), shape: BoxShape.circle),
                ),
                const SizedBox(height: 4),
                Text('Active', style: GoogleFonts.inter(fontSize: 10, color: kGreyColor)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Empty State ──────────────────────────────────────────────────────────────

class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.restaurant_menu_outlined, size: 60, color: kLightGrey),
          const SizedBox(height: 16),
          Text('Select a meal to view details', style: GoogleFonts.inter(fontSize: 15, color: kGreyColor)),
          const SizedBox(height: 8),
          Text('or create a new one', style: GoogleFonts.inter(fontSize: 13, color: kGreyColor)),
        ],
      ),
    );
  }
}

// ─── Meal Detail ──────────────────────────────────────────────────────────────

class _MealDetail extends StatelessWidget {
  final MenuItem item;
  const _MealDetail({required this.item});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('Meal Details', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w700, color: kDarkColor)),
              const Spacer(),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.edit_outlined, size: 16),
                label: const Text('Edit'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: kPrimaryGreen,
                  side: const BorderSide(color: kPrimaryGreen),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
              const SizedBox(width: 10),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.delete_outline, size: 16),
                label: const Text('Delete'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red,
                  side: const BorderSide(color: Colors.red),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(item.imageUrl, width: 240, height: 180, fit: BoxFit.cover,
                    errorBuilder: (_, e, s) => Container(width: 240, height: 180, color: kCardColor, child: const Icon(Icons.fastfood, size: 60, color: kGreyColor))),
              ),
              const SizedBox(width: 28),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.name, style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w700, color: kDarkColor)),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(color: kPrimaryGreen.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(6)),
                      child: Text(item.category, style: GoogleFonts.inter(fontSize: 12, color: kPrimaryGreen, fontWeight: FontWeight.w500)),
                    ),
                    const SizedBox(height: 10),
                    Text(item.description, style: GoogleFonts.inter(fontSize: 14, color: kGreyColor, height: 1.6)),
                    const SizedBox(height: 14),
                    Text('EGP ${item.price.toStringAsFixed(0)}', style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w700, color: kPrimaryGreen)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),
          // Nutrition
          Text('Nutritional Info', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600, color: kDarkColor)),
          const SizedBox(height: 14),
          Row(
            children: [
              _NutritionChip(label: 'Calories', value: '${item.nutrition.calories}', unit: 'kcal', color: const Color(0xFFF59E0B)),
              const SizedBox(width: 12),
              _NutritionChip(label: 'Protein', value: item.nutrition.protein.toStringAsFixed(0), unit: 'g', color: const Color(0xFF3B82F6)),
              const SizedBox(width: 12),
              _NutritionChip(label: 'Carbs', value: item.nutrition.carbs.toStringAsFixed(0), unit: 'g', color: const Color(0xFF10B981)),
              const SizedBox(width: 12),
              _NutritionChip(label: 'Fats', value: item.nutrition.fats.toStringAsFixed(0), unit: 'g', color: const Color(0xFFEF4444)),
            ],
          ),
          const SizedBox(height: 28),
          // Ingredients
          if (item.ingredients.isNotEmpty) ...[
            Text('Ingredients', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600, color: kDarkColor)),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: item.ingredients
                  .map((ing) => Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(color: kBgColor, borderRadius: BorderRadius.circular(8)),
                        child: Text('${ing.name} — ${ing.amount}', style: GoogleFonts.inter(fontSize: 13, color: kDarkColor)),
                      ))
                  .toList(),
            ),
          ],
          const SizedBox(height: 24),
          // Portions
          if (item.portions.isNotEmpty) ...[
            Text('Portions', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600, color: kDarkColor)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              children: item.portions
                  .map((p) => Chip(
                        label: Text(p, style: GoogleFonts.inter(fontSize: 12, color: kDarkColor)),
                        backgroundColor: kCardColor,
                        side: BorderSide.none,
                      ))
                  .toList(),
            ),
          ],
        ],
      ),
    );
  }
}

class _NutritionChip extends StatelessWidget {
  final String label, value, unit;
  final Color color;
  const _NutritionChip({required this.label, required this.value, required this.unit, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Column(
        children: [
          Text('$value $unit', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: color)),
          const SizedBox(height: 4),
          Text(label, style: GoogleFonts.inter(fontSize: 12, color: kGreyColor)),
        ],
      ),
    );
  }
}

// ─── New Meal Form ────────────────────────────────────────────────────────────

class _NewMealForm extends StatefulWidget {
  const _NewMealForm();

  @override
  State<_NewMealForm> createState() => _NewMealFormState();
}

class _NewMealFormState extends State<_NewMealForm> {
  final _nameCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  String _category = 'Chicken';
  final List<Map<String, String>> _ingredients = [];
  final _ingNameCtrl = TextEditingController();
  final _ingAmountCtrl = TextEditingController();
  final _carbsCtrl = TextEditingController();
  final _proteinCtrl = TextEditingController();
  final _fatsCtrl = TextEditingController();
  final _fiberCtrl = TextEditingController();
  bool _hasImage = false;

  @override
  void dispose() {
    _nameCtrl.dispose(); _descCtrl.dispose(); _priceCtrl.dispose();
    _ingNameCtrl.dispose(); _ingAmountCtrl.dispose();
    _carbsCtrl.dispose(); _proteinCtrl.dispose(); _fatsCtrl.dispose(); _fiberCtrl.dispose();
    super.dispose();
  }

  void _addIngredient() {
    if (_ingNameCtrl.text.trim().isEmpty) return;
    setState(() {
      _ingredients.add({'name': _ingNameCtrl.text.trim(), 'amount': _ingAmountCtrl.text.trim()});
      _ingNameCtrl.clear(); _ingAmountCtrl.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(28),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left column: main info + ingredients
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('New Meal', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w700, color: kDarkColor)),
                const SizedBox(height: 24),
                _section('Meal Information'),
                const SizedBox(height: 16),
                _formLabel('Meal Name'),
                const SizedBox(height: 8),
                _formField(_nameCtrl, 'e.g. Grilled Chicken Bowl'),
                const SizedBox(height: 16),
                _formLabel('Category'),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  initialValue: _category,
                  items: mockRestaurants.first.categories
                      .map((c) => DropdownMenuItem(value: c, child: Text(c, style: GoogleFonts.inter(fontSize: 14))))
                      .toList(),
                  onChanged: (v) => setState(() => _category = v!),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: kCardColor,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                  ),
                  style: GoogleFonts.inter(fontSize: 14, color: kDarkColor),
                ),
                const SizedBox(height: 16),
                _formLabel('Description'),
                const SizedBox(height: 8),
                _formField(_descCtrl, 'Describe your meal...', maxLines: 3),
                const SizedBox(height: 16),
                _formLabel('Price (EGP)'),
                const SizedBox(height: 8),
                _formField(_priceCtrl, '0.00', keyboardType: TextInputType.number),
                const SizedBox(height: 28),
                _section('Add Ingredients'),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(flex: 2, child: _formField(_ingNameCtrl, 'Ingredient name')),
                    const SizedBox(width: 10),
                    Expanded(child: _formField(_ingAmountCtrl, 'Amount (e.g. 100g)')),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: _addIngredient,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kPrimaryGreen,
                        foregroundColor: kWhite,
                        elevation: 0,
                        minimumSize: const Size(48, 50),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Icon(Icons.add, size: 20),
                    ),
                  ],
                ),
                if (_ingredients.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: kBgColor, borderRadius: BorderRadius.circular(12)),
                    child: Column(
                      children: _ingredients.asMap().entries.map((e) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          children: [
                            const Icon(Icons.check_circle_outline, size: 14, color: kPrimaryGreen),
                            const SizedBox(width: 8),
                            Text('${e.value['name']} — ${e.value['amount']}', style: GoogleFonts.inter(fontSize: 13, color: kDarkColor)),
                            const Spacer(),
                            GestureDetector(
                              onTap: () => setState(() => _ingredients.removeAt(e.key)),
                              child: const Icon(Icons.close, size: 14, color: kGreyColor),
                            ),
                          ],
                        ),
                      )).toList(),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 28),
          // Right column: image + nutrition
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 44),
                _section('Upload Meal Image'),
                const SizedBox(height: 16),
                GestureDetector(
                  onTap: () => setState(() => _hasImage = !_hasImage),
                  child: Container(
                    height: 180,
                    decoration: BoxDecoration(
                      color: _hasImage ? kPrimaryGreen.withValues(alpha: 0.08) : kBgColor,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: _hasImage ? kPrimaryGreen.withValues(alpha: 0.3) : kLightGrey, width: 1.5, style: BorderStyle.solid),
                    ),
                    child: _hasImage
                        ? Stack(alignment: Alignment.center, children: [
                            Image.network(
                              'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=400',
                              height: 180,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (_, e, s) => const Icon(Icons.image, size: 40, color: kGreyColor),
                            ),
                            Container(
                              color: Colors.black.withValues(alpha: 0.3),
                              child: const Icon(Icons.check_circle, color: kWhite, size: 36),
                            ),
                          ])
                        : Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.cloud_upload_outlined, size: 36, color: kGreyColor),
                              const SizedBox(height: 8),
                              Text('Click to upload image', style: GoogleFonts.inter(fontSize: 13, color: kGreyColor)),
                              Text('PNG, JPG up to 5MB', style: GoogleFonts.inter(fontSize: 11, color: kLightGrey)),
                            ],
                          ),
                  ),
                ),
                const SizedBox(height: 28),
                _section('Nutritional Info (per serving)'),
                const SizedBox(height: 16),
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 2.8,
                  children: [
                    _NutritionField(label: 'Carbs', unit: 'g', color: const Color(0xFF10B981), controller: _carbsCtrl),
                    _NutritionField(label: 'Protein', unit: 'g', color: const Color(0xFF3B82F6), controller: _proteinCtrl),
                    _NutritionField(label: 'Fats', unit: 'g', color: const Color(0xFFEF4444), controller: _fatsCtrl),
                    _NutritionField(label: 'Fiber', unit: 'g', color: const Color(0xFFF59E0B), controller: _fiberCtrl),
                  ],
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kPrimaryGreen,
                      foregroundColor: kWhite,
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: Text('Save Meal', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600)),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      foregroundColor: kGreyColor,
                      side: const BorderSide(color: kLightGrey),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: Text('Save as Draft', style: GoogleFonts.inter(fontSize: 15)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _section(String title) => Text(title, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600, color: kDarkColor));
  Widget _formLabel(String text) => Text(text, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500, color: kDarkColor));

  Widget _formField(TextEditingController ctrl, String hint, {int maxLines = 1, TextInputType? keyboardType}) {
    return TextField(
      controller: ctrl,
      maxLines: maxLines,
      keyboardType: keyboardType,
      style: GoogleFonts.inter(fontSize: 14, color: kDarkColor),
      decoration: InputDecoration(hintText: hint, hintStyle: GoogleFonts.inter(color: kGreyColor, fontSize: 14)),
    );
  }
}

class _NutritionField extends StatelessWidget {
  final String label, unit;
  final Color color;
  final TextEditingController controller;
  const _NutritionField({required this.label, required this.unit, required this.color, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          Container(width: 3, height: 24, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2))),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: kDarkColor),
              decoration: InputDecoration(
                hintText: label,
                hintStyle: GoogleFonts.inter(fontSize: 12, color: kGreyColor),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                filled: false,
                contentPadding: EdgeInsets.zero,
                isDense: true,
              ),
            ),
          ),
          Text(unit, style: GoogleFonts.inter(fontSize: 11, color: color, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
