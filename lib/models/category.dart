import 'package:flutter/material.dart';

class Category {
  final String name;
  final String displayName;
  final IconData icon;
  final Color color;

  const Category({
    required this.name,
    required this.displayName,
    required this.icon,
    required this.color,
  });
}

class Categories {
  static const List<Category> all = [
    Category(
      name: 'daily',
      displayName: 'Daily Conversation',
      icon: Icons.chat_bubble_outline,
      color: Colors.blue,
    ),
    Category(
      name: 'emotions',
      displayName: 'Emotions',
      icon: Icons.sentiment_satisfied_alt,
      color: Colors.pink,
    ),
    Category(
      name: 'opinions',
      displayName: 'Opinions',
      icon: Icons.comment,
      color: Colors.orange,
    ),
    Category(
      name: 'business',
      displayName: 'Business',
      icon: Icons.business_center,
      color: Colors.indigo,
    ),
    Category(
      name: 'travel',
      displayName: 'Travel',
      icon: Icons.flight,
      color: Colors.green,
    ),
    Category(
      name: 'food',
      displayName: 'Food & Dining',
      icon: Icons.restaurant,
      color: Colors.red,
    ),
    Category(
      name: 'shopping',
      displayName: 'Shopping',
      icon: Icons.shopping_cart,
      color: Colors.purple,
    ),
    Category(
      name: 'health',
      displayName: 'Health',
      icon: Icons.favorite,
      color: Colors.teal,
    ),
    Category(
      name: 'social',
      displayName: 'Social',
      icon: Icons.people,
      color: Colors.amber,
    ),
    Category(
      name: 'time',
      displayName: 'Time & Schedule',
      icon: Icons.schedule,
      color: Colors.cyan,
    ),
  ];
  
  static Category getByName(String name) {
    return all.firstWhere(
      (cat) => cat.name == name,
      orElse: () => all.first,
    );
  }
}