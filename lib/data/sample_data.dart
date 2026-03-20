import 'package:flutter/material.dart';

import '../models/app_models.dart';

class SampleData {
  static const heroOffer = 'Weekend Feast: Free dessert on orders over Rs 699';

  static const loyaltyMessage =
      'Order 4 more times this month to unlock the Maharaja Gold pass.';

  static const kitchenPoint = DeliveryPoint(label: 'Desi Kitchen', x: 0.14, y: 0.3);
  static const customerPoint = DeliveryPoint(label: 'Your Home', x: 0.84, y: 0.72);

  static final menu = <MenuItem>[
    MenuItem(
      id: 'dum-biryani',
      name: 'Hyderabadi Dum Biryani',
      description: 'Long-grain basmati, saffron steam, mint raita and deep masala.',
      price: 329,
      prepMinutes: 24,
      rating: 4.8,
      category: FoodCategory.biryani,
      color: const Color(0xFFB45309),
      tags: const [DietaryTag.bestseller, DietaryTag.spicy],
      isFeatured: true,
    ),
    MenuItem(
      id: 'butter-chicken',
      name: 'Old Delhi Butter Chicken',
      description: 'Velvety tomato makhani gravy with charred tandoori chicken.',
      price: 349,
      prepMinutes: 20,
      rating: 4.7,
      category: FoodCategory.curry,
      color: const Color(0xFFBE3E1B),
      tags: const [DietaryTag.chefPick],
      isFeatured: true,
    ),
    MenuItem(
      id: 'paneer-tikka',
      name: 'Smoky Paneer Tikka',
      description: 'Charred cottage cheese skewers with coriander chutney.',
      price: 279,
      prepMinutes: 18,
      rating: 4.6,
      category: FoodCategory.street,
      color: const Color(0xFF2F855A),
      tags: const [DietaryTag.veg, DietaryTag.chefPick],
      isFeatured: false,
    ),
    MenuItem(
      id: 'garlic-naan',
      name: 'Garlic Butter Naan',
      description: 'Soft tandoor bread brushed with garlic butter and herbs.',
      price: 79,
      prepMinutes: 8,
      rating: 4.5,
      category: FoodCategory.bread,
      color: const Color(0xFF805AD5),
      tags: const [DietaryTag.veg],
      isFeatured: false,
    ),
    MenuItem(
      id: 'masala-dosa',
      name: 'Mysore Masala Dosa',
      description: 'Crisp dosa with spiced potato, chutneys and sambar.',
      price: 219,
      prepMinutes: 16,
      rating: 4.7,
      category: FoodCategory.street,
      color: const Color(0xFFF59E0B),
      tags: const [DietaryTag.veg, DietaryTag.bestseller],
      isFeatured: true,
    ),
    MenuItem(
      id: 'gulab-jamun',
      name: 'Gulab Jamun Duo',
      description: 'Warm khoya dumplings in cardamom rose syrup.',
      price: 119,
      prepMinutes: 6,
      rating: 4.9,
      category: FoodCategory.desserts,
      color: const Color(0xFFC53030),
      tags: const [DietaryTag.veg],
      isFeatured: false,
    ),
    MenuItem(
      id: 'mango-lassi',
      name: 'Mango Lassi',
      description: 'Creamy Alphonso yogurt cooler to balance the heat.',
      price: 99,
      prepMinutes: 5,
      rating: 4.8,
      category: FoodCategory.drinks,
      color: const Color(0xFFDD6B20),
      tags: const [DietaryTag.veg],
      isFeatured: false,
    ),
    MenuItem(
      id: 'dal-makhani',
      name: 'Dal Makhani',
      description: 'Slow-simmered black lentils finished with cream and butter.',
      price: 249,
      prepMinutes: 17,
      rating: 4.6,
      category: FoodCategory.curry,
      color: const Color(0xFF6B46C1),
      tags: const [DietaryTag.veg],
      isFeatured: false,
    ),
  ];
}
