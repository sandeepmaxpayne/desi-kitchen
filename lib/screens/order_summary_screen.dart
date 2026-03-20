import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/app_models.dart';
import '../services/app_state.dart';
import '../widgets/delivery_map.dart';

class OrderSummaryScreen extends StatelessWidget {
  const OrderSummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final order = state.activeOrder;

    if (order == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Track order')),
        body: Center(
          child: FilledButton(
            onPressed: () => Navigator.pushNamedAndRemoveUntil(context, '/home', (_) => false),
            child: const Text('Browse menu'),
          ),
        ),
      );
    }

    final snapshot = state.snapshotForOrder(order);

    return Scaffold(
      backgroundColor: const Color(0xFFFFFBF5),
      appBar: AppBar(
        title: Text('Order ${order.id}'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 18, 18, 32),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
              boxShadow: const [
                BoxShadow(color: Color(0x12000000), blurRadius: 20, offset: Offset(0, 8)),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  snapshot.statusText,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 14),
                LinearProgressIndicator(
                  value: snapshot.progress,
                  minHeight: 10,
                  borderRadius: BorderRadius.circular(999),
                  backgroundColor: const Color(0xFFFFEDD5),
                  color: const Color(0xFFEA580C),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    _StatCard(
                      label: 'Prep time left',
                      value: '${snapshot.prepLeftMinutes} min',
                      icon: Icons.soup_kitchen_rounded,
                    ),
                    _StatCard(
                      label: 'Arrival ETA',
                      value: '${snapshot.arrivalLeftMinutes} min',
                      icon: Icons.schedule_rounded,
                    ),
                    _StatCard(
                      label: 'Rider',
                      value: order.riderName,
                      icon: Icons.person_pin_circle_rounded,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          DeliveryMapCard(order: order, snapshot: snapshot),
          const SizedBox(height: 18),
          _Timeline(stage: snapshot.stage),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Order items',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 12),
                ...order.items.map(
                  (line) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            '${line.quantity}x ${line.item.name}',
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                        Text('Rs ${line.total.toStringAsFixed(0)}'),
                      ],
                    ),
                  ),
                ),
                const Divider(height: 30),
                Row(
                  children: [
                    const Text(
                      'Total paid',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                    ),
                    const Spacer(),
                    Text(
                      'Rs ${order.total.toStringAsFixed(0)}',
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 170,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF7ED),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFF9A3412)),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(color: Color(0xFF6B7280))),
          const SizedBox(height: 6),
          Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
        ],
      ),
    );
  }
}

class _Timeline extends StatelessWidget {
  const _Timeline({required this.stage});

  final OrderStage stage;

  @override
  Widget build(BuildContext context) {
    final steps = [
      (OrderStage.received, 'Order received'),
      (OrderStage.cooking, 'Cooking fresh'),
      (OrderStage.packing, 'Packing'),
      (OrderStage.onTheWay, 'On the way'),
      (OrderStage.arriving, 'Arriving'),
      (OrderStage.delivered, 'Delivered'),
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Live order timeline',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 14),
          ...steps.map((entry) {
            final reached = entry.$1.index <= stage.index;
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  Icon(
                    reached ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
                    color: reached ? const Color(0xFF16A34A) : const Color(0xFFD1D5DB),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    entry.$2,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: reached ? Colors.black : const Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

