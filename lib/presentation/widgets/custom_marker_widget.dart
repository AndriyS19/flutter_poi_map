// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class CustomMarkerWidget extends StatelessWidget {
  final String? category;
  final bool isSelected;

  const CustomMarkerWidget({
    super.key,
    this.category,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = _getCategoryColor(category);
    
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: isSelected ? color.withOpacity(0.8) : color,
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.white,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Icon(
        _getCategoryIcon(category),
        color: Colors.white,
        size: 20,
      ),
    );
  }

  Color _getCategoryColor(String? category) {
    switch (category?.toLowerCase()) {
      case 'landmark':
        return Colors.red;
      case 'religious':
        return Colors.purple;
      case 'historical':
        return Colors.brown;
      case 'education':
        return Colors.blue;
      case 'park':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  IconData _getCategoryIcon(String? category) {
    switch (category?.toLowerCase()) {
      case 'landmark':
        return Icons.location_city;
      case 'religious':
        return Icons.church;
      case 'historical':
        return Icons.account_balance;
      case 'education':
        return Icons.school;
      case 'park':
        return Icons.park;
      default:
        return Icons.place;
    }
  }
}