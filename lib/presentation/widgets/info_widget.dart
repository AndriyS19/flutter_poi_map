import 'package:flutter/material.dart';
import '../../domain/entities/poi_entity.dart';

class PoiInfoWidget extends StatelessWidget {
  final PoiEntity poi;
  final VoidCallback onClose;

  const PoiInfoWidget({super.key, required this.poi, required this.onClose});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    poi.name,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
                IconButton(onPressed: onClose, icon: const Icon(Icons.close), visualDensity: VisualDensity.compact),
              ],
            ),
            const SizedBox(height: 8),
            Text(poi.description, style: Theme.of(context).textTheme.bodyMedium),
            if (poi.category != null) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  _getCategoryDisplayName(poi.category!),
                  style: Theme.of(
                    context,
                  ).textTheme.labelSmall?.copyWith(color: Theme.of(context).colorScheme.onPrimaryContainer),
                ),
              ),
            ],
            const SizedBox(height: 8),
            Text(
              'Coordinates: ${poi.latitude.toStringAsFixed(4)}, ${poi.longitude.toStringAsFixed(4)}',
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }

  String _getCategoryDisplayName(String category) {
    switch (category.toLowerCase()) {
      case 'landmark':
        return 'Landmark';
      case 'religious':
        return 'Religious site';
      case 'historical':
        return 'Historical site';
      case 'education':
        return 'Education';
      case 'park':
        return 'Park';
      default:
        return category;
    }
  }
}
