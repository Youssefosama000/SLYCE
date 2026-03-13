import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latlong2/latlong.dart';
import '../../app_theme.dart';

class OrderTrackingScreen extends StatefulWidget {
  final String orderId;
  const OrderTrackingScreen({super.key, this.orderId = '#12345'});

  @override
  State<OrderTrackingScreen> createState() => _OrderTrackingScreenState();
}

class _OrderTrackingScreenState extends State<OrderTrackingScreen> {
  // Cairo: 5th Settlement area
  static const _restaurantPos = LatLng(30.0074, 31.4794);
  static const _deliveryPos = LatLng(30.0231, 31.4697);
  static const _courierPos = LatLng(30.0152, 31.4745);

  // 0 = picking up, 1 = on the way, 2 = delivered
  int _step = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _buildMap(),
          _buildBackButton(context),
          _buildBottomSheet(),
        ],
      ),
    );
  }

  Widget _buildMap() {
    return FlutterMap(
      options: const MapOptions(
        initialCenter: _courierPos,
        initialZoom: 14.5,
      ),
      children: [
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: 'com.slyce.app',
        ),
        MarkerLayer(
          markers: [
            _marker(_restaurantPos, Icons.store_rounded, kPrimaryGreen),
            _marker(_deliveryPos, Icons.home_rounded, kDarkColor),
            _marker(_courierPos, Icons.delivery_dining_rounded, const Color(0xFFFF6B35)),
          ],
        ),
        PolylineLayer(
          polylines: [
            Polyline(
              points: const [_restaurantPos, _courierPos, _deliveryPos],
              color: kPrimaryGreen,
              strokeWidth: 3.0,
            ),
          ],
        ),
      ],
    );
  }

  Marker _marker(LatLng point, IconData icon, Color color) {
    return Marker(
      point: point,
      width: 42,
      height: 42,
      child: Container(
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(color: kWhite, width: 2),
          boxShadow: const [
            BoxShadow(color: Color(0x33000000), blurRadius: 8),
          ],
        ),
        child: Icon(icon, color: kWhite, size: 20),
      ),
    );
  }

  Widget _buildBackButton(BuildContext context) {
    return Positioned(
      top: MediaQuery.of(context).padding.top + 8,
      left: 16,
      child: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Container(
          width: 40,
          height: 40,
          decoration: const BoxDecoration(
            color: kWhite,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(color: Color(0x22000000), blurRadius: 8),
            ],
          ),
          child: const Icon(Icons.arrow_back, color: kDarkColor, size: 20),
        ),
      ),
    );
  }

  Widget _buildBottomSheet() {
    final steps = [
      _TrackingStep(
        icon: Icons.store_rounded,
        label: 'Picking up your order...',
        sublabel: 'Restaurant is preparing your food',
      ),
      _TrackingStep(
        icon: Icons.delivery_dining_rounded,
        label: 'On the way!',
        sublabel: 'Your courier is heading to you',
      ),
      _TrackingStep(
        icon: Icons.home_rounded,
        label: 'Delivered!',
        sublabel: 'Enjoy your meal',
      ),
    ];

    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
        decoration: const BoxDecoration(
          color: kBgColor,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          boxShadow: [
            BoxShadow(
              color: Color(0x22000000),
              blurRadius: 16,
              offset: Offset(0, -4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Drag handle
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: kLightGrey,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Text(
              steps[_step].label,
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: kDarkColor,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              steps[_step].sublabel,
              style: GoogleFonts.inter(fontSize: 13, color: kGreyColor),
            ),
            const SizedBox(height: 20),
            _buildProgressBar(),
            const SizedBox(height: 20),
            // Dev helper to simulate step changes
            Row(
              children: List.generate(
                steps.length,
                (i) => Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: GestureDetector(
                    onTap: () => setState(() => _step = i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 7),
                      decoration: BoxDecoration(
                        color: _step == i ? kPrimaryGreen : kCardColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        ['Picking up', 'On the way', 'Delivered'][i],
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: _step == i ? kWhite : kGreyColor,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressBar() {
    return Row(
      children: List.generate(3, (i) {
        final done = i <= _step;
        return Expanded(
          child: Row(
            children: [
              _StepDot(
                icon: [
                  Icons.store_rounded,
                  Icons.delivery_dining_rounded,
                  Icons.home_rounded,
                ][i],
                active: done,
              ),
              if (i < 2)
                Expanded(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    height: 3,
                    color: i < _step ? kPrimaryGreen : kLightGrey,
                  ),
                ),
            ],
          ),
        );
      }),
    );
  }
}

class _TrackingStep {
  final IconData icon;
  final String label;
  final String sublabel;

  const _TrackingStep({
    required this.icon,
    required this.label,
    required this.sublabel,
  });
}

class _StepDot extends StatelessWidget {
  final IconData icon;
  final bool active;

  const _StepDot({required this.icon, required this.active});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: active ? kPrimaryGreen : kLightGrey,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 18, color: active ? kWhite : kGreyColor),
    );
  }
}
