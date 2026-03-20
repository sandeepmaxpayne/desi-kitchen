import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/sample_data.dart';
import '../models/app_models.dart';
import '../services/app_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFFFFBF5),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final horizontalPadding = constraints.maxWidth > 900 ? 36.0 : 18.0;

            return SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(horizontalPadding, 18, horizontalPadding, 120),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1100),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _Header(state: state),
                      const SizedBox(height: 20),
                      _HeroCard(theme: theme, state: state),
                      const SizedBox(height: 24),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: FoodCategory.values
                            .map((category) => _CategoryChip(category: category))
                            .toList(growable: false),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'Chef specials',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 14),
                      _FeaturedRail(items: state.featuredItems),
                      const SizedBox(height: 26),
                      Row(
                        children: [
                          Text(
                            'Explore menu',
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '${state.filteredMenu.length} dishes',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: const Color(0xFF7C2D12),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: constraints.maxWidth > 800 ? 2 : 1,
                          childAspectRatio: constraints.maxWidth > 800 ? 1.9 : 1.35,
                          crossAxisSpacing: 18,
                          mainAxisSpacing: 18,
                        ),
                        itemCount: state.filteredMenu.length,
                        itemBuilder: (context, index) {
                          return _MenuCard(item: state.filteredMenu[index]);
                        },
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: state.cartItemCount == 0
          ? null
          : FloatingActionButton.extended(
              onPressed: () => Navigator.pushNamed(context, '/cart'),
              backgroundColor: const Color(0xFF7C2D12),
              foregroundColor: Colors.white,
              icon: const Icon(Icons.shopping_bag_rounded),
              label: Text('Cart ${state.cartItemCount} | Rs ${state.total.toStringAsFixed(0)}'),
            ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.state});

  final AppState state;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Good evening',
                style: TextStyle(
                  color: Color(0xFF9A3412),
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Fresh desi comfort, delivered fast.',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
            ],
          ),
        ),
        if (state.activeOrder != null)
          FilledButton.tonalIcon(
            onPressed: () => Navigator.pushNamed(context, '/order-summary'),
            icon: const Icon(Icons.location_searching_rounded),
            label: const Text('Track order'),
          )
        else
          FilledButton.tonalIcon(
            onPressed: () => Navigator.pushNamed(context, '/storage-admin'),
            icon: const Icon(Icons.cloud_upload_rounded),
            label: const Text('Storage admin'),
          ),
      ],
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({
    required this.theme,
    required this.state,
  });

  final ThemeData theme;
  final AppState state;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(34),
        gradient: const LinearGradient(
          colors: [Color(0xFF7C2D12), Color(0xFFEA580C), Color(0xFFFB923C)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.16),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              SampleData.heroOffer,
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'From dum biryani to hot jalebis, build a meal worth tracking in real time.',
            style: theme.textTheme.headlineMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 18),
          TextField(
            onChanged: state.updateSearch,
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              hintText: 'Search biryani, paneer, lassi...',
              prefixIcon: const Icon(Icons.search_rounded),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _MetricPill(label: 'Delivery', value: '28-35 min'),
              _MetricPill(label: 'Loyalty', value: '${state.loyaltyPoints} pts'),
              _MetricPill(label: 'Live map', value: 'Enabled'),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetricPill extends StatelessWidget {
  const _MetricPill({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Text(
        '$label: $value',
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({required this.category});

  final FoodCategory category;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final isSelected = state.selectedCategory == category;

    return ChoiceChip(
      selected: isSelected,
      onSelected: (_) => context.read<AppState>().selectCategory(category),
      label: Text(_categoryLabel(category)),
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : const Color(0xFF7C2D12),
        fontWeight: FontWeight.w700,
      ),
      selectedColor: const Color(0xFF7C2D12),
      backgroundColor: const Color(0xFFFFEDD5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
    );
  }

  String _categoryLabel(FoodCategory category) {
    return switch (category) {
      FoodCategory.biryani => 'Biryani',
      FoodCategory.curry => 'Curries',
      FoodCategory.bread => 'Breads',
      FoodCategory.street => 'Street food',
      FoodCategory.desserts => 'Desserts',
      FoodCategory.drinks => 'Drinks',
    };
  }
}

class _FeaturedRail extends StatelessWidget {
  const _FeaturedRail({required this.items});

  final List<MenuItem> items;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 178,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 14),
        itemBuilder: (context, index) {
          final item = items[index];
          return Container(
            width: 280,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: item.color,
              borderRadius: BorderRadius.circular(26),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  item.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Color(0xFFF8FAFC)),
                ),
                const Spacer(),
                Row(
                  children: [
                    Text(
                      'Rs ${item.price.toStringAsFixed(0)}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const Spacer(),
                    FilledButton(
                      onPressed: () => context.read<AppState>().addToCart(item),
                      style: FilledButton.styleFrom(backgroundColor: Colors.white),
                      child: Text(
                        'Add',
                        style: TextStyle(color: item.color, fontWeight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  const _MenuCard({required this.item});

  final MenuItem item;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(
                    color: item.color.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Icon(Icons.restaurant_menu_rounded, color: item.color),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFEDD5),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${item.rating} ★',
                    style: const TextStyle(
                      color: Color(0xFF9A3412),
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              item.name,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            Text(
              item.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: Color(0xFF6B7280), height: 1.45),
            ),
            const Spacer(),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: item.tags
                  .map(
                    (tag) => Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: item.color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Text(
                        switch (tag) {
                          DietaryTag.veg => 'Veg',
                          DietaryTag.spicy => 'Spicy',
                          DietaryTag.bestseller => 'Bestseller',
                          DietaryTag.chefPick => 'Chef pick',
                        },
                        style: TextStyle(color: item.color, fontWeight: FontWeight.w700),
                      ),
                    ),
                  )
                  .toList(growable: false),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Text(
                  'Rs ${item.price.toStringAsFixed(0)}',
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
                ),
                const Spacer(),
                Text(
                  '${item.prepMinutes} min',
                  style: const TextStyle(
                    color: Color(0xFF9A3412),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(width: 10),
                FilledButton.icon(
                  onPressed: () => context.read<AppState>().addToCart(item),
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF7C2D12),
                    foregroundColor: Colors.white,
                  ),
                  icon: const Icon(Icons.add_rounded),
                  label: const Text('Add'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
