import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../app_theme.dart';

class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
  int _filterIndex = 0;

  static const _filters = ['All', 'Pending', 'Preparing', 'On the way', 'Delivered', 'Cancelled'];

  static const _allOrders = [
    _Order(id: '#4521', customer: 'Ahmed Hassan', items: 'Panda Noodles × 2, Chicken B.B.Q × 1', total: 'EGP 490', status: 'Preparing', date: 'Mar 13, 2:14 PM', avatar: 'A'),
    _Order(id: '#4520', customer: 'Sara Nour', items: 'Mediterranean Quinoa Bowl × 1', total: 'EGP 315', status: 'On the way', date: 'Mar 13, 1:58 PM', avatar: 'S'),
    _Order(id: '#4519', customer: 'Karim Adel', items: 'Grilled Salmon Bowl × 2', total: 'EGP 560', status: 'Delivered', date: 'Mar 13, 1:30 PM', avatar: 'K'),
    _Order(id: '#4518', customer: 'Laila Mostafa', items: 'Chicken B.B.Q Plate × 1', total: 'EGP 180', status: 'Delivered', date: 'Mar 13, 12:55 PM', avatar: 'L'),
    _Order(id: '#4517', customer: 'Omar Tarek', items: 'Quinoa Power Salad × 1, Grilled Salmon × 1', total: 'EGP 475', status: 'On the way', date: 'Mar 13, 12:20 PM', avatar: 'O'),
    _Order(id: '#4516', customer: 'Nadia Sami', items: 'Chicken Cashew Nut Plate × 2', total: 'EGP 370', status: 'Delivered', date: 'Mar 13, 11:47 AM', avatar: 'N'),
    _Order(id: '#4515', customer: 'Hassan Khaled', items: 'Chicken Meal × 3', total: 'EGP 480', status: 'Cancelled', date: 'Mar 13, 11:10 AM', avatar: 'H'),
    _Order(id: '#4514', customer: 'Rania Fawzy', items: 'Panda Noodles × 1', total: 'EGP 155', status: 'Delivered', date: 'Mar 13, 10:33 AM', avatar: 'R'),
    _Order(id: '#4513', customer: 'Youssef Gamal', items: 'Mediterranean Quinoa Bowl × 2', total: 'EGP 630', status: 'Cancelled', date: 'Mar 13, 10:05 AM', avatar: 'Y'),
    _Order(id: '#4512', customer: 'Dina Maged', items: 'Grilled Salmon Bowl × 1', total: 'EGP 280', status: 'Delivered', date: 'Mar 13, 9:44 AM', avatar: 'D'),
    _Order(id: '#4511', customer: 'Tamer Hossam', items: 'Chicken B.B.Q × 1, Quinoa Salad × 1', total: 'EGP 375', status: 'Pending', date: 'Mar 13, 9:15 AM', avatar: 'T'),
    _Order(id: '#4510', customer: 'Mona Sherif', items: 'Chicken Cashew × 1', total: 'EGP 185', status: 'Pending', date: 'Mar 13, 8:50 AM', avatar: 'M'),
  ];

  List<_Order> get _filtered {
    if (_filterIndex == 0) return _allOrders;
    return _allOrders.where((o) => o.status == _filters[_filterIndex]).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header row
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Order History', style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w700, color: kDarkColor)),
                  Text('${_allOrders.length} orders total', style: GoogleFonts.inter(fontSize: 13, color: kGreyColor)),
                ],
              ),
              const Spacer(),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.download_outlined, size: 16),
                label: const Text('Export'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: kDarkColor,
                  side: const BorderSide(color: kLightGrey),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
              const SizedBox(width: 10),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.filter_list_outlined, size: 16),
                label: const Text('Filter'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: kPrimaryGreen,
                  foregroundColor: kWhite,
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          // Filter tabs
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(_filters.length, (i) {
                final selected = _filterIndex == i;
                final count = i == 0 ? _allOrders.length : _allOrders.where((o) => o.status == _filters[i]).length;
                return GestureDetector(
                  onTap: () => setState(() => _filterIndex = i),
                  child: Container(
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: selected ? kPrimaryGreen : kWhite,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: selected ? kPrimaryGreen : kLightGrey),
                    ),
                    child: Row(
                      children: [
                        Text(
                          _filters[i],
                          style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500, color: selected ? kWhite : kGreyColor),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                          decoration: BoxDecoration(
                            color: selected ? kWhite.withValues(alpha: 0.2) : kBgColor,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            '$count',
                            style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: selected ? kWhite : kGreyColor),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 20),
          // Table
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: kWhite,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 2))],
              ),
              child: Column(
                children: [
                  // Table header
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    decoration: const BoxDecoration(
                      color: kBgColor,
                      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                    ),
                    child: Row(
                      children: ['Order ID', 'Customer', 'Items', 'Total', 'Date', 'Status', 'Action']
                          .map((h) => Expanded(child: Text(h, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: kGreyColor))))
                          .toList(),
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: _filtered.length,
                      itemBuilder: (_, i) => _OrderTile(order: _filtered[i]),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Order Model ──────────────────────────────────────────────────────────────

class _Order {
  final String id, customer, items, total, status, date, avatar;
  const _Order({required this.id, required this.customer, required this.items, required this.total, required this.status, required this.date, required this.avatar});
}

// ─── Order Tile ───────────────────────────────────────────────────────────────

class _OrderTile extends StatelessWidget {
  final _Order order;
  const _OrderTile({required this.order});

  _StatusStyle get _style {
    return switch (order.status) {
      'Delivered' => _StatusStyle(const Color(0xFF10B981), const Color(0xFFD1FAE5)),
      'Cancelled' => _StatusStyle(const Color(0xFFEF4444), const Color(0xFFFEE2E2)),
      'On the way' => _StatusStyle(const Color(0xFF3B82F6), const Color(0xFFDBEAFE)),
      'Preparing' => _StatusStyle(const Color(0xFFF59E0B), const Color(0xFFFEF3C7)),
      'Pending' => _StatusStyle(const Color(0xFF8B5CF6), const Color(0xFFEDE9FE)),
      _ => _StatusStyle(kGreyColor, kBgColor),
    };
  }

  @override
  Widget build(BuildContext context) {
    final style = _style;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: kLightGrey, width: 0.5))),
      child: Row(
        children: [
          Expanded(child: Text(order.id, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: kDarkColor))),
          Expanded(
            child: Row(
              children: [
                CircleAvatar(
                  radius: 14,
                  backgroundColor: kPrimaryGreen.withValues(alpha: 0.12),
                  child: Text(order.avatar, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: kPrimaryGreen)),
                ),
                const SizedBox(width: 8),
                Expanded(child: Text(order.customer, style: GoogleFonts.inter(fontSize: 13, color: kDarkColor), overflow: TextOverflow.ellipsis)),
              ],
            ),
          ),
          Expanded(child: Text(order.items, style: GoogleFonts.inter(fontSize: 12, color: kGreyColor), overflow: TextOverflow.ellipsis, maxLines: 1)),
          Expanded(child: Text(order.total, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: kDarkColor))),
          Expanded(child: Text(order.date, style: GoogleFonts.inter(fontSize: 12, color: kGreyColor))),
          Expanded(
            child: Container(
              width: 90,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: style.bg, borderRadius: BorderRadius.circular(6)),
              child: Text(order.status, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w500, color: style.fg)),
            ),
          ),
          Expanded(
            child: IconButton(
              icon: const Icon(Icons.more_horiz, size: 18, color: kGreyColor),
              onPressed: () {},
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusStyle {
  final Color fg, bg;
  const _StatusStyle(this.fg, this.bg);
}
