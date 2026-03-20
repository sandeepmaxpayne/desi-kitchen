import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/app_models.dart';
import '../services/app_state.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();

    return Scaffold(
      backgroundColor: const Color(0xFFFFFBF5),
      appBar: AppBar(
        title: const Text('Your cart'),
      ),
      body: state.cart.isEmpty
          ? const Center(
              child: Text(
                'Your cart is empty.\nAdd a few dishes to get started.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(18, 14, 18, 120),
              children: [
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFEDD5),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Text(
                    'Customize spice levels, skip cutlery if you want, and we will keep the prep ETA updated.',
                    style: TextStyle(
                      color: Color(0xFF7C2D12),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                ...state.cart.map((line) => _CartLineCard(line: line)),
                const SizedBox(height: 18),
                SwitchListTile.adaptive(
                  value: state.scheduleForLater,
                  onChanged: state.toggleScheduling,
                  contentPadding: EdgeInsets.zero,
                  title: const Text(
                    'Schedule for slightly later',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: const Text('Adds 10 minutes to prep for a smoother delivery handoff.'),
                ),
                const SizedBox(height: 18),
                _PriceRow(label: 'Subtotal', value: state.subtotal),
                _PriceRow(label: 'Delivery', value: state.deliveryFee),
                _PriceRow(label: 'Discount', value: -state.discount, highlight: true),
                const Divider(height: 30),
                _PriceRow(label: 'Total', value: state.total, bold: true),
              ],
            ),
      bottomNavigationBar: state.cart.isEmpty
          ? null
          : SafeArea(
              minimum: const EdgeInsets.all(18),
              child: FilledButton(
                onPressed: () => Navigator.pushNamed(context, '/payment'),
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF7C2D12),
                  padding: const EdgeInsets.symmetric(vertical: 18),
                ),
                child: Text(
                  'Continue to checkout | Rs ${state.total.toStringAsFixed(0)}',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                ),
              ),
            ),
    );
  }
}

class _CartLineCard extends StatelessWidget {
  const _CartLineCard({required this.line});

  final CartLine line;

  @override
  Widget build(BuildContext context) {
    final state = context.read<AppState>();

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(color: Color(0x12000000), blurRadius: 18, offset: Offset(0, 8)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  line.item.name,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                ),
              ),
              Text(
                'Rs ${line.total.toStringAsFixed(0)}',
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              IconButton.filledTonal(
                onPressed: () => state.decrementLine(line),
                icon: const Icon(Icons.remove_rounded),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  '${line.quantity}',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                ),
              ),
              IconButton.filled(
                onPressed: () => state.incrementLine(line),
                icon: const Icon(Icons.add_rounded),
              ),
              const Spacer(),
              Text(
                '${line.item.prepMinutes} min prep',
                style: const TextStyle(
                  color: Color(0xFF9A3412),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Text(
            'Spice level',
            style: TextStyle(fontWeight: FontWeight.w700),
          ),
          Slider(
            value: line.spiceLevel.toDouble(),
            min: 1,
            max: 5,
            divisions: 4,
            label: '${line.spiceLevel}',
            activeColor: const Color(0xFFEA580C),
            onChanged: (value) => state.updateSpice(line, value.round()),
          ),
          CheckboxListTile(
            value: line.addCutlery,
            onChanged: (value) => state.updateCutlery(line, value ?? false),
            contentPadding: EdgeInsets.zero,
            title: const Text('Add cutlery and tissues'),
            controlAffinity: ListTileControlAffinity.leading,
          ),
        ],
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  const _PriceRow({
    required this.label,
    required this.value,
    this.bold = false,
    this.highlight = false,
  });

  final String label;
  final double value;
  final bool bold;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontSize: bold ? 18 : 15,
      fontWeight: bold ? FontWeight.w800 : FontWeight.w600,
      color: highlight ? const Color(0xFF15803D) : null,
    );
    final prefix = value < 0 ? '- ' : '';

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Text(label, style: style),
          const Spacer(),
          Text('${prefix}Rs ${value.abs().toStringAsFixed(0)}', style: style),
        ],
      ),
    );
  }
}
