import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../app_theme.dart';

class OverviewPage extends StatelessWidget {
  const OverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Summary cards
          const _SummaryCards(),
          const SizedBox(height: 28),
          // Charts + Live Monitor row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 3, child: const _RevenueChart()),
              const SizedBox(width: 20),
              Expanded(flex: 2, child: const _LiveMonitor()),
            ],
          ),
          const SizedBox(height: 28),
          const _RecentOrders(),
        ],
      ),
    );
  }
}

// ─── Summary Cards ────────────────────────────────────────────────────────────

class _SummaryCards extends StatelessWidget {
  const _SummaryCards();

  @override
  Widget build(BuildContext context) {
    const cards = [
      _CardData(icon: Icons.receipt_long_outlined, label: 'Total Orders', value: '1,284', delta: '+12%', positive: true),
      _CardData(icon: Icons.attach_money_outlined, label: 'Revenue', value: 'EGP 48,920', delta: '+8.3%', positive: true),
      _CardData(icon: Icons.people_outline, label: 'Customers', value: '892', delta: '+5.1%', positive: true),
      _CardData(icon: Icons.cancel_outlined, label: 'Cancellations', value: '24', delta: '-2.4%', positive: false),
    ];

    return Row(
      children: cards
          .map((c) => Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: _SummaryCard(data: c),
                ),
              ))
          .toList(),
    );
  }
}

class _CardData {
  final IconData icon;
  final String label;
  final String value;
  final String delta;
  final bool positive;
  const _CardData({required this.icon, required this.label, required this.value, required this.delta, required this.positive});
}

class _SummaryCard extends StatelessWidget {
  final _CardData data;
  const _SummaryCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: kPrimaryGreen.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(data.icon, color: kPrimaryGreen, size: 18),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: data.positive ? const Color(0xFFE8F5E9) : const Color(0xFFFFEBEE),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  data.delta,
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: data.positive ? const Color(0xFF2E7D32) : const Color(0xFFC62828),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(data.value, style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w700, color: kDarkColor)),
          const SizedBox(height: 4),
          Text(data.label, style: GoogleFonts.inter(fontSize: 13, color: kGreyColor)),
        ],
      ),
    );
  }
}

// ─── Revenue Chart ────────────────────────────────────────────────────────────

class _RevenueChart extends StatelessWidget {
  const _RevenueChart();

  static const _weeklyData = [3200.0, 4100.0, 3800.0, 5200.0, 4700.0, 6300.0, 5800.0, 4900.0, 5600.0, 6800.0, 7200.0, 6500.0];
  static const _months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Revenue Overview', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: kDarkColor)),
                  Text('Monthly earnings this year', style: GoogleFonts.inter(fontSize: 12, color: kGreyColor)),
                ],
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  border: Border.all(color: kLightGrey),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text('2025', style: GoogleFonts.inter(fontSize: 13, color: kDarkColor)),
              ),
            ],
          ),
          const SizedBox(height: 28),
          SizedBox(
            height: 200,
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                maxY: 9000,
                barTouchData: BarTouchData(
                  touchTooltipData: BarTouchTooltipData(
                    getTooltipColor: (_) => kDarkColor,
                    getTooltipItem: (group, groupIndex, rod, rodIndex) => BarTooltipItem(
                      'EGP ${rod.toY.toInt()}',
                      GoogleFonts.inter(color: kWhite, fontSize: 12, fontWeight: FontWeight.w500),
                    ),
                  ),
                ),
                titlesData: FlTitlesData(
                  show: true,
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 44,
                      getTitlesWidget: (value, meta) => Text(
                        '${(value / 1000).toStringAsFixed(0)}k',
                        style: GoogleFonts.inter(fontSize: 11, color: kGreyColor),
                      ),
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) => Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text(
                          _months[value.toInt()],
                          style: GoogleFonts.inter(fontSize: 10, color: kGreyColor),
                        ),
                      ),
                    ),
                  ),
                ),
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  getDrawingHorizontalLine: (_) => const FlLine(color: kLightGrey, strokeWidth: 1),
                ),
                borderData: FlBorderData(show: false),
                barGroups: List.generate(
                  _weeklyData.length,
                  (i) => BarChartGroupData(
                    x: i,
                    barRods: [
                      BarChartRodData(
                        toY: _weeklyData[i],
                        color: kPrimaryGreen,
                        width: 14,
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(5)),
                        backDrawRodData: BackgroundBarChartRodData(
                          show: true,
                          toY: 9000,
                          color: kPrimaryGreen.withValues(alpha: 0.06),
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
}

// ─── Live Monitor ─────────────────────────────────────────────────────────────

class _LiveMonitor extends StatelessWidget {
  const _LiveMonitor();

  @override
  Widget build(BuildContext context) {
    const liveOrders = [
      _LiveOrder(id: '#4521', item: 'Panda Noodles Soup', status: 'Preparing', statusColor: Color(0xFFF59E0B)),
      _LiveOrder(id: '#4520', item: 'Mediterranean Quinoa Bowl', status: 'On the way', statusColor: Color(0xFF3B82F6)),
      _LiveOrder(id: '#4519', item: 'Grilled Salmon Bowl', status: 'Delivered', statusColor: Color(0xFF10B981)),
      _LiveOrder(id: '#4518', item: 'Chicken B.B.Q Plate', status: 'Preparing', statusColor: Color(0xFFF59E0B)),
      _LiveOrder(id: '#4517', item: 'Quinoa Power Salad', status: 'On the way', statusColor: Color(0xFF3B82F6)),
    ];

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('Live Monitor', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: kDarkColor)),
              const SizedBox(width: 8),
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(color: Color(0xFF10B981), shape: BoxShape.circle),
              ),
              const Spacer(),
              Text('5 active', style: GoogleFonts.inter(fontSize: 12, color: kGreyColor)),
            ],
          ),
          const SizedBox(height: 20),
          ...liveOrders.map((o) => _LiveOrderTile(order: o)),
        ],
      ),
    );
  }
}

class _LiveOrder {
  final String id;
  final String item;
  final String status;
  final Color statusColor;
  const _LiveOrder({required this.id, required this.item, required this.status, required this.statusColor});
}

class _LiveOrderTile extends StatelessWidget {
  final _LiveOrder order;
  const _LiveOrderTile({required this.order});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Text(order.id, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: kDarkColor)),
          const SizedBox(width: 10),
          Expanded(child: Text(order.item, style: GoogleFonts.inter(fontSize: 12, color: kGreyColor), overflow: TextOverflow.ellipsis)),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: order.statusColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(order.status, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w500, color: order.statusColor)),
          ),
        ],
      ),
    );
  }
}

// ─── Recent Orders ────────────────────────────────────────────────────────────

class _RecentOrders extends StatelessWidget {
  const _RecentOrders();

  static const _orders = [
    _OrderRow(id: '#4516', customer: 'Ahmed Hassan', items: 'Panda Noodles × 2', total: 'EGP 310', status: 'Delivered', time: '12 min ago'),
    _OrderRow(id: '#4515', customer: 'Sara Nour', items: 'Mediterranean Bowl', total: 'EGP 315', status: 'Delivered', time: '28 min ago'),
    _OrderRow(id: '#4514', customer: 'Karim Adel', items: 'Chicken B.B.Q × 1', total: 'EGP 180', status: 'Cancelled', time: '45 min ago'),
    _OrderRow(id: '#4513', customer: 'Laila Mostafa', items: 'Quinoa Salad × 1', total: 'EGP 195', status: 'Delivered', time: '1h ago'),
    _OrderRow(id: '#4512', customer: 'Omar Tarek', items: 'Salmon Bowl × 2', total: 'EGP 560', status: 'Delivered', time: '1.5h ago'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
            child: Row(
              children: [
                Text('Recent Orders', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: kDarkColor)),
                const Spacer(),
                TextButton(
                  onPressed: () {},
                  child: Text('View all', style: GoogleFonts.inter(fontSize: 13, color: kPrimaryGreen)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          // Table header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
            color: kBgColor,
            child: Row(
              children: ['Order ID', 'Customer', 'Items', 'Total', 'Status', 'Time']
                  .map((h) => Expanded(child: Text(h, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: kGreyColor))))
                  .toList(),
            ),
          ),
          ..._orders.map((o) => _OrderRowTile(order: o)),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

class _OrderRow {
  final String id, customer, items, total, status, time;
  const _OrderRow({required this.id, required this.customer, required this.items, required this.total, required this.status, required this.time});
}

class _OrderRowTile extends StatelessWidget {
  final _OrderRow order;
  const _OrderRowTile({required this.order});

  Color get _statusColor => order.status == 'Delivered' ? const Color(0xFF10B981) : const Color(0xFFEF4444);
  Color get _statusBg => order.status == 'Delivered' ? const Color(0xFFD1FAE5) : const Color(0xFFFEE2E2);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: kLightGrey, width: 0.5))),
      child: Row(
        children: [
          Expanded(child: Text(order.id, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: kDarkColor))),
          Expanded(child: Text(order.customer, style: GoogleFonts.inter(fontSize: 13, color: kDarkColor))),
          Expanded(child: Text(order.items, style: GoogleFonts.inter(fontSize: 13, color: kGreyColor))),
          Expanded(child: Text(order.total, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: kDarkColor))),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: _statusBg, borderRadius: BorderRadius.circular(6)),
              child: Text(order.status, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: _statusColor)),
            ),
          ),
          Expanded(child: Text(order.time, style: GoogleFonts.inter(fontSize: 12, color: kGreyColor))),
        ],
      ),
    );
  }
}
