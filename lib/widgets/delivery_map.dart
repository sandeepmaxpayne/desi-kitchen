import 'package:flutter/material.dart';

import '../models/app_models.dart';

class DeliveryMapCard extends StatelessWidget {
  const DeliveryMapCard({
    super.key,
    required this.order,
    required this.snapshot,
  });

  final LiveOrder order;
  final OrderStatusSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 280,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [Color(0xFFFDF2E2), Color(0xFFFFE3C2)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: _MapPainter(
                kitchenPoint: order.kitchenPoint,
                customerPoint: order.customerPoint,
                riderPosition: snapshot.riderPosition,
              ),
            ),
          ),
          _PointLabel(point: order.kitchenPoint, icon: Icons.storefront_rounded),
          _PointLabel(point: order.customerPoint, icon: Icons.home_rounded),
          _RiderBubble(position: snapshot.riderPosition),
        ],
      ),
    );
  }
}

class _PointLabel extends StatelessWidget {
  const _PointLabel({
    required this.point,
    required this.icon,
  });

  final DeliveryPoint point;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Stack(
          children: [
            Positioned(
              left: constraints.maxWidth * point.x - 20,
              top: constraints.maxHeight * point.y - 22,
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: Colors.white,
                    child: Icon(icon, color: const Color(0xFF9A3412)),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.95),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      point.label,
                      style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _RiderBubble extends StatelessWidget {
  const _RiderBubble({required this.position});

  final Offset position;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Stack(
          children: [
            AnimatedPositioned(
              duration: const Duration(milliseconds: 700),
              curve: Curves.easeInOut,
              left: constraints.maxWidth * position.dx - 22,
              top: constraints.maxHeight * position.dy - 22,
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFF7C2D12),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x33000000),
                      blurRadius: 16,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: const Icon(Icons.delivery_dining_rounded, color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _MapPainter extends CustomPainter {
  const _MapPainter({
    required this.kitchenPoint,
    required this.customerPoint,
    required this.riderPosition,
  });

  final DeliveryPoint kitchenPoint;
  final DeliveryPoint customerPoint;
  final Offset riderPosition;

  @override
  void paint(Canvas canvas, Size size) {
    final roadPaint = Paint()
      ..color = const Color(0xFF9A3412).withOpacity(0.18)
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 18
      ..style = PaintingStyle.stroke;

    final activePaint = Paint()
      ..color = const Color(0xFFEA580C)
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 8
      ..style = PaintingStyle.stroke;

    final start = Offset(size.width * kitchenPoint.x, size.height * kitchenPoint.y);
    final end = Offset(size.width * customerPoint.x, size.height * customerPoint.y);
    final rider = Offset(size.width * riderPosition.dx, size.height * riderPosition.dy);

    final path = Path()
      ..moveTo(start.dx, start.dy)
      ..cubicTo(
        size.width * 0.34,
        size.height * 0.1,
        size.width * 0.6,
        size.height * 0.95,
        end.dx,
        end.dy,
      );
    canvas.drawPath(path, roadPaint);

    final activePath = Path()
      ..moveTo(start.dx, start.dy)
      ..cubicTo(
        size.width * 0.34,
        size.height * 0.1,
        size.width * 0.6,
        size.height * 0.95,
        rider.dx,
        rider.dy,
      );
    canvas.drawPath(activePath, activePaint);

    final blockPaint = Paint()..color = Colors.white.withOpacity(0.38);
    for (final rect in [
      Rect.fromLTWH(size.width * 0.18, size.height * 0.68, 60, 26),
      Rect.fromLTWH(size.width * 0.42, size.height * 0.18, 72, 28),
      Rect.fromLTWH(size.width * 0.62, size.height * 0.52, 64, 24),
      Rect.fromLTWH(size.width * 0.08, size.height * 0.12, 70, 24),
    ]) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(12)),
        blockPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _MapPainter oldDelegate) {
    return oldDelegate.riderPosition != riderPosition;
  }
}
