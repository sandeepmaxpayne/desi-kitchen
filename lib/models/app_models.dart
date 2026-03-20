import 'package:flutter/material.dart';

enum FoodCategory { biryani, curry, bread, street, desserts, drinks }

enum DietaryTag { veg, spicy, bestseller, chefPick }

enum OrderStage { received, cooking, packing, onTheWay, arriving, delivered }

class MenuItem {
  const MenuItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.prepMinutes,
    required this.rating,
    required this.category,
    required this.color,
    required this.tags,
    required this.isFeatured,
  });

  final String id;
  final String name;
  final String description;
  final double price;
  final int prepMinutes;
  final double rating;
  final FoodCategory category;
  final Color color;
  final List<DietaryTag> tags;
  final bool isFeatured;
}

class CartLine {
  CartLine({
    required this.item,
    this.quantity = 1,
    this.spiceLevel = 2,
    this.addCutlery = false,
    this.note = '',
  });

  final MenuItem item;
  int quantity;
  int spiceLevel;
  bool addCutlery;
  String note;

  double get total => item.price * quantity;
}

class DeliveryPoint {
  const DeliveryPoint({
    required this.label,
    required this.x,
    required this.y,
  });

  final String label;
  final double x;
  final double y;
}

class OrderStatusSnapshot {
  const OrderStatusSnapshot({
    required this.stage,
    required this.progress,
    required this.prepLeftMinutes,
    required this.arrivalLeftMinutes,
    required this.riderPosition,
    required this.statusText,
  });

  final OrderStage stage;
  final double progress;
  final int prepLeftMinutes;
  final int arrivalLeftMinutes;
  final Offset riderPosition;
  final String statusText;
}

class LiveOrder {
  LiveOrder({
    required this.id,
    required this.items,
    required this.placedAt,
    required this.estimatedPrepMinutes,
    required this.estimatedTravelMinutes,
    required this.subtotal,
    required this.deliveryFee,
    required this.discount,
    required this.address,
    required this.riderName,
    required this.riderPhone,
    required this.kitchenPoint,
    required this.customerPoint,
  });

  final String id;
  final List<CartLine> items;
  final DateTime placedAt;
  final int estimatedPrepMinutes;
  final int estimatedTravelMinutes;
  final double subtotal;
  final double deliveryFee;
  final double discount;
  final String address;
  final String riderName;
  final String riderPhone;
  final DeliveryPoint kitchenPoint;
  final DeliveryPoint customerPoint;

  double get total => subtotal + deliveryFee - discount;

  int get totalDurationMinutes => estimatedPrepMinutes + estimatedTravelMinutes;
}
