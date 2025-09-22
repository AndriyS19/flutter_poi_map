import '../entities/poi_entity.dart';

abstract class PoiRepositoryInterface {
  Future<List<PoiEntity>> getPois();
  Future<void> addPoi(PoiEntity poi);
}