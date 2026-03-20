import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../models/app_models.dart';

class AppState extends ChangeNotifier {
  AppState() {
    _selectedCategory = FoodCategory.biryani;
  }

  final List<CartLine> _cart = [];
  FoodCategory _selectedCategory = FoodCategory.biryani;
  LiveOrder? _activeOrder;
  Timer? _orderTimer;
  String _searchQuery = '';
  bool _scheduleForLater = false;
  int _loyaltyPoints = 180;

  List<MenuItem> get menu => SampleData.menu;
  List<CartLine> get cart => List.unmodifiable(_cart);
  FoodCategory get selectedCategory => _selectedCategory;
  LiveOrder? get activeOrder => _activeOrder;
  String get searchQuery => _searchQuery;
  bool get scheduleForLater => _scheduleForLater;
  int get loyaltyPoints => _loyaltyPoints;

  List<MenuItem> get featuredItems =>
      menu.where((item) => item.isFeatured).toList(growable: false);

  List<MenuItem> get filteredMenu {
    return menu.where((item) {
      final categoryMatch = item.category == _selectedCategory;
      final query = _searchQuery.trim().toLowerCase();
      final queryMatch = query.isEmpty ||
          item.name.toLowerCase().contains(query) ||
          item.description.toLowerCase().contains(query);
      return categoryMatch && queryMatch;
    }).toList(growable: false);
  }

  int get cartItemCount =>
      _cart.fold<int>(0, (sum, line) => sum + line.quantity);

  double get subtotal =>
      _cart.fold<double>(0, (sum, line) => sum + line.total);

  double get discount => subtotal >= 699 ? 89 : 0;

  double get deliveryFee => subtotal == 0 ? 0 : 49;

  double get total => subtotal + deliveryFee - discount;

  void selectCategory(FoodCategory category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void updateSearch(String value) {
    _searchQuery = value;
    notifyListeners();
  }

  void toggleScheduling(bool value) {
    _scheduleForLater = value;
    notifyListeners();
  }

  void addToCart(MenuItem item) {
    final existing = _cart.cast<CartLine?>().firstWhere(
          (line) => line?.item.id == item.id,
          orElse: () => null,
        );
    if (existing != null) {
      existing.quantity += 1;
    } else {
      _cart.add(CartLine(item: item));
    }
    notifyListeners();
  }

  void incrementLine(CartLine line) {
    line.quantity += 1;
    notifyListeners();
  }

  void decrementLine(CartLine line) {
    if (line.quantity == 1) {
      _cart.remove(line);
    } else {
      line.quantity -= 1;
    }
    notifyListeners();
  }

  void updateSpice(CartLine line, int value) {
    line.spiceLevel = value;
    notifyListeners();
  }

  void updateCutlery(CartLine line, bool value) {
    line.addCutlery = value;
    notifyListeners();
  }

  void clearCart({bool notify = true}) {
    _cart.clear();
    if (notify) {
      notifyListeners();
    }
  }

  LiveOrder placeOrder() {
    final prep = _cart.fold<int>(12, (sum, line) => max(sum, line.item.prepMinutes));
    final travel = 18;
    final order = LiveOrder(
      id: 'DK${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
      items: _cart
          .map(
            (line) => CartLine(
              item: line.item,
              quantity: line.quantity,
              spiceLevel: line.spiceLevel,
              addCutlery: line.addCutlery,
              note: line.note,
            ),
          )
          .toList(growable: false),
      placedAt: DateTime.now(),
      estimatedPrepMinutes: prep + (_scheduleForLater ? 10 : 0),
      estimatedTravelMinutes: travel,
      subtotal: subtotal,
      deliveryFee: deliveryFee,
      discount: discount,
      address: '221B Spice Avenue, Kolkata',
      riderName: 'Aman',
      riderPhone: '+91 98XXX XX421',
      kitchenPoint: SampleData.kitchenPoint,
      customerPoint: SampleData.customerPoint,
    );

    _activeOrder = order;
    _loyaltyPoints += 24;
    clearCart(notify: false);
    _orderTimer?.cancel();
    _orderTimer = Timer.periodic(const Duration(seconds: 20), (_) {
      notifyListeners();
    });
    notifyListeners();
    return order;
  }

  OrderStatusSnapshot snapshotForOrder(LiveOrder order) {
    final elapsedSeconds = DateTime.now().difference(order.placedAt).inSeconds;
    final totalSeconds = max(order.totalDurationMinutes * 60, 1);
    final progress = (elapsedSeconds / totalSeconds).clamp(0.0, 1.0);
    final prepSeconds = order.estimatedPrepMinutes * 60;

    final stage = switch (progress) {
      < 0.12 => OrderStage.received,
      < 0.48 => OrderStage.cooking,
      < 0.62 => OrderStage.packing,
      < 0.88 => OrderStage.onTheWay,
      < 1.0 => OrderStage.arriving,
      _ => OrderStage.delivered,
    };

    final prepLeft =
        max(0, ((prepSeconds - elapsedSeconds) / 60).ceil());
    final arrivalLeft =
        max(0, ((totalSeconds - elapsedSeconds) / 60).ceil());

    final routeProgress = ((progress - 0.58) / 0.42).clamp(0.0, 1.0);
    final riderPosition = Offset.lerp(
          Offset(order.kitchenPoint.x, order.kitchenPoint.y),
          Offset(order.customerPoint.x, order.customerPoint.y),
          routeProgress,
        ) ??
        Offset(order.kitchenPoint.x, order.kitchenPoint.y);

    final statusText = switch (stage) {
      OrderStage.received => 'Order confirmed. The kitchen is lining up your feast.',
      OrderStage.cooking => 'Chefs are cooking fresh now. Aroma level: dangerous.',
      OrderStage.packing => 'Your meal is being packed with chutneys and care.',
      OrderStage.onTheWay => 'Aman picked up your order and is riding your way.',
      OrderStage.arriving => 'Aman is nearby. Keep your phone handy for delivery.',
      OrderStage.delivered => 'Delivered. Time to eat while it is still steaming.',
    };

    return OrderStatusSnapshot(
      stage: stage,
      progress: progress,
      prepLeftMinutes: prepLeft,
      arrivalLeftMinutes: arrivalLeft,
      riderPosition: riderPosition,
      statusText: statusText,
    );
  }

  @override
  void dispose() {
    _orderTimer?.cancel();
    super.dispose();
  }
}
