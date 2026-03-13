import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../app_theme.dart';
import '../../data/mock_data.dart';

class SubscribeScreen extends StatefulWidget {
  const SubscribeScreen({super.key});

  @override
  State<SubscribeScreen> createState() => _SubscribeScreenState();
}

class _SubscribeScreenState extends State<SubscribeScreen> {
  bool _isWeekly = true;
  final Set<String> _selectedDays = {'Mon', 'Tue', 'Wed'};
  final List<String> _days = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];

  @override
  Widget build(BuildContext context) {
    final restaurant = mockRestaurants.first;
    final items = restaurant.menu.take(4).toList();

    return Scaffold(
      backgroundColor: kBgColor,
      appBar: AppBar(
        backgroundColor: kBgColor,
        elevation: 0,
        title: Text(
          'Subscribe',
          style: GoogleFonts.inter(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: kDarkColor,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 100),
        children: [
          _buildBillingCycle(),
          const SizedBox(height: 20),
          _buildDeliveryDays(),
          const SizedBox(height: 20),
          _buildDeliveryDetails(),
          const SizedBox(height: 24),
          Text(
            'Chicken',
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: kDarkColor,
            ),
          ),
          const SizedBox(height: 12),
          ...items.take(2).map((item) => _SubscribeItemTile(item: item)),
          const SizedBox(height: 8),
          Text(
            'Panda Meals',
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: kDarkColor,
            ),
          ),
          const SizedBox(height: 12),
          ...items.skip(2).map((item) => _SubscribeItemTile(item: item)),
        ],
      ),
      bottomSheet: _buildSubscribeButton(),
    );
  }

  Widget _buildBillingCycle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Billing Cycle',
          style: GoogleFonts.inter(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: kDarkColor,
          ),
        ),
        const SizedBox(height: 10),
        Container(
          height: 42,
          decoration: BoxDecoration(
            color: kCardColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              _CycleTab(
                label: 'Weekly',
                selected: _isWeekly,
                onTap: () => setState(() => _isWeekly = true),
              ),
              _CycleTab(
                label: 'Monthly',
                selected: !_isWeekly,
                onTap: () => setState(() => _isWeekly = false),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDeliveryDays() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select delivery days',
          style: GoogleFonts.inter(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: kDarkColor,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: _days.map((day) {
            final selected = _selectedDays.contains(day);
            return GestureDetector(
              onTap: () => setState(() {
                if (selected) {
                  _selectedDays.remove(day);
                } else {
                  _selectedDays.add(day);
                }
              }),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 160),
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: selected ? kPrimaryGreen : kCardColor,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  day.substring(0, 1),
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: selected ? kWhite : kGreyColor,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: _days.map((day) {
            return SizedBox(
              width: 38,
              child: Center(
                child: Text(
                  day,
                  style: GoogleFonts.inter(fontSize: 10, color: kGreyColor),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildDeliveryDetails() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Delivery details',
                style: GoogleFonts.inter(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: kDarkColor,
                ),
              ),
              const Icon(Icons.edit_outlined, size: 18, color: kGreyColor),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(Icons.home_outlined, color: kPrimaryGreen, size: 18),
              const SizedBox(width: 8),
              Text(
                'Home',
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: kDarkColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.only(left: 26),
            child: Text(
              '5th Settlement, New Cairo\nApartment 4B, Building 12',
              style: GoogleFonts.inter(fontSize: 12, color: kGreyColor),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubscribeButton() {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 28),
      decoration: const BoxDecoration(
        color: kBgColor,
        boxShadow: [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 16,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: GestureDetector(
        onTap: () {},
        child: Container(
          height: 54,
          decoration: BoxDecoration(
            color: kPrimaryGreen,
            borderRadius: BorderRadius.circular(16),
          ),
          alignment: Alignment.center,
          child: Text(
            'Subscribe  •  ${_isWeekly ? "Weekly" : "Monthly"}',
            style: GoogleFonts.inter(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: kWhite,
            ),
          ),
        ),
      ),
    );
  }
}

class _CycleTab extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _CycleTab({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          margin: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            color: selected ? kPrimaryGreen : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: selected ? kWhite : kGreyColor,
            ),
          ),
        ),
      ),
    );
  }
}

class _SubscribeItemTile extends StatefulWidget {
  final dynamic item;
  const _SubscribeItemTile({required this.item});

  @override
  State<_SubscribeItemTile> createState() => _SubscribeItemTileState();
}

class _SubscribeItemTileState extends State<_SubscribeItemTile> {
  bool _added = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: kCardColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: SizedBox(
              width: 68,
              height: 68,
              child: Image.network(
                widget.item.imageUrl as String,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) =>
                    Container(color: kLightGrey),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.item.name as String,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: kDarkColor,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  '${widget.item.nutrition.calories} kcal',
                  style: GoogleFonts.inter(fontSize: 11, color: kGreyColor),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${(widget.item.price as double).toInt()} EGP',
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: kDarkColor,
                ),
              ),
              const SizedBox(height: 6),
              GestureDetector(
                onTap: () => setState(() => _added = !_added),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 160),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    color: _added ? kPrimaryGreen : kLightGrey,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    _added ? 'Added' : 'Add',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: _added ? kWhite : kDarkColor,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
