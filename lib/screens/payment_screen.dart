import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/sample_data.dart';
import '../services/app_state.dart';

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final prepBase = state.cart.isEmpty
        ? 0
        : state.cart
            .map((line) => line.item.prepMinutes)
            .reduce((value, element) => value > element ? value : element);

    return Scaffold(
      backgroundColor: const Color(0xFFFFFBF5),
      appBar: AppBar(title: const Text('Checkout')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 18, 18, 120),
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
                const Text(
                  'Delivery to',
                  style: TextStyle(color: Color(0xFF9A3412), fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                const Text(
                  '221B Spice Avenue, Kolkata',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 18),
                _InfoTile(
                  icon: Icons.timer_outlined,
                  title: 'Prep estimate',
                  subtitle: '${prepBase + (state.scheduleForLater ? 10 : 0)}-${prepBase + 6 + (state.scheduleForLater ? 10 : 0)} min',
                ),
                const _InfoTile(
                  icon: Icons.delivery_dining_rounded,
                  title: 'Delivery estimate',
                  subtitle: 'Arrives in about 35 minutes with live map tracking',
                ),
                const _InfoTile(
                  icon: Icons.workspace_premium_outlined,
                  title: 'Bonus perk',
                  subtitle: SampleData.loyaltyMessage,
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Payment method',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),
          const _MethodCard(
            title: 'UPI / Wallet',
            subtitle: 'Fastest for this order. Reward points apply.',
            icon: Icons.account_balance_wallet_rounded,
            selected: true,
          ),
          const _MethodCard(
            title: 'Cash on delivery',
            subtitle: 'Keep exact change ready for a quicker handoff.',
            icon: Icons.payments_rounded,
          ),
          const _MethodCard(
            title: 'Card',
            subtitle: 'Secure payment for saved or new cards.',
            icon: Icons.credit_card_rounded,
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.all(18),
        child: FilledButton(
          onPressed: state.cart.isEmpty
              ? null
              : () {
                  context.read<AppState>().placeOrder();
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/order-summary',
                    ModalRoute.withName('/home'),
                  );
                },
          style: FilledButton.styleFrom(
            backgroundColor: const Color(0xFF7C2D12),
            padding: const EdgeInsets.symmetric(vertical: 18),
          ),
          child: Text(
            'Pay Rs ${state.total.toStringAsFixed(0)} and place order',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          ),
        ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: const Color(0xFFFFEDD5),
            child: Icon(icon, color: const Color(0xFF9A3412)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                Text(subtitle, style: const TextStyle(color: Color(0xFF6B7280))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MethodCard extends StatelessWidget {
  const _MethodCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    this.selected = false,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: selected ? const Color(0xFFFFEDD5) : Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: selected ? const Color(0xFFEA580C) : const Color(0xFFE5E7EB),
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: selected ? const Color(0xFFFFFBF5) : const Color(0xFFF3F4F6),
            child: Icon(icon, color: const Color(0xFF9A3412)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                Text(subtitle, style: const TextStyle(color: Color(0xFF6B7280))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
