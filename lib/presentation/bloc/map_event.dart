import 'package:equatable/equatable.dart';
import '../../../domain/entities/poi_entity.dart';

abstract class MapEvent extends Equatable {
  const MapEvent();

  @override
  List<Object?> get props => [];
}

class LoadPoisEvent extends MapEvent {}

class PoiSelectedEvent extends MapEvent {
  final PoiEntity poi;

  const PoiSelectedEvent(this.poi);

  @override
  List<Object?> get props => [poi];
}

class ClearSelectedPoiEvent extends MapEvent {}

class ClearAllPoisEvent extends MapEvent {}
