import 'package:flutter/material.dart';

enum CoffeeCategory {
  all('Semua', Icons.apps_rounded),
  kopi('Kopi', Icons.coffee_rounded),
  nonKopi('Non-Kopi', Icons.emoji_food_beverage_rounded),
  makanan('Makanan', Icons.bakery_dining_rounded);

  const CoffeeCategory(this.label, this.icon);

  final String label;
  final IconData icon;
}

/// Entity murni milik layer domain: tidak tahu apa pun soal UI state maupun sumber data.
class CoffeeItem {
  const CoffeeItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.rating,
    required this.imageUrl,
  });

  final String id;
  final String name;
  final String description;
  final int price;
  final CoffeeCategory category;
  final double rating;
  final String imageUrl;
}
