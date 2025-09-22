import 'package:equatable/equatable.dart';

class PoiEntity extends Equatable {
  final int? id;
  final String name;
  final String description;
  final double latitude;
  final double longitude;
  final String? category;

  const PoiEntity({
    this.id,
    required this.name,
    required this.description,
    required this.latitude,
    required this.longitude,
    this.category,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        latitude,
        longitude,
        category,
      ];
}