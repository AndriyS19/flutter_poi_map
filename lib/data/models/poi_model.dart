import 'package:json_annotation/json_annotation.dart';
import 'package:test_maps/domain/entities/poi_entity.dart';

part 'poi_model.g.dart'; 

@JsonSerializable()
class PoiModel extends PoiEntity {
  const PoiModel({
    super.id,
    required super.name,
    required super.description,
    required super.latitude,
    required super.longitude,
    super.category,
  });

  factory PoiModel.fromJson(Map<String, dynamic> json) =>
      _$PoiModelFromJson(json);

  Map<String, dynamic> toJson() => _$PoiModelToJson(this);

  factory PoiModel.fromMap(Map<String, dynamic> map) {
    return PoiModel(
      id: map['id'] as int?,
      name: map['name'] as String,
      description: map['description'] as String,
      latitude: map['latitude'] as double,
      longitude: map['longitude'] as double,
      category: map['category'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'description': description,
      'latitude': latitude,
      'longitude': longitude,
      'category': category,
    };
  }
}