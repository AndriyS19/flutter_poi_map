import 'dart:developer';

import '../../domain/entities/poi_entity.dart';
import '../../domain/repositories/poi_repository_interface.dart';
import '../../core/utils/database_helper.dart';
import '../models/poi_model.dart';

class PoiRepository implements PoiRepositoryInterface {
  final DatabaseHelper _databaseHelper = DatabaseHelper.instance;

  @override
  Future<List<PoiEntity>> getPois() async {
    final poisModels = await _databaseHelper.getAllPois();
    return poisModels;
  }

  @override
  Future<void> addPoi(PoiEntity poi) async {
    final poiModel = PoiModel(
      name: poi.name,
      description: poi.description,
      latitude: poi.latitude,
      longitude: poi.longitude,
      category: poi.category,
    );
    await _databaseHelper.insertPoi(poiModel);
  }

  Future<void> clearAllPois() async {
    log('Cleared data');
  }
}
