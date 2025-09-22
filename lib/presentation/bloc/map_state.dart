import 'package:equatable/equatable.dart';
import '../../../domain/entities/poi_entity.dart';

abstract class MapState extends Equatable {
  const MapState();

  @override
  List<Object?> get props => [];
}

class MapInitial extends MapState {}

class MapLoading extends MapState {}

class MapLoaded extends MapState {
  final List<PoiEntity> pois;
  final PoiEntity? selectedPoi;

  const MapLoaded({
    required this.pois,
    this.selectedPoi,
  });

  MapLoaded copyWith({
    List<PoiEntity>? pois,
    PoiEntity? selectedPoi,
    bool clearSelectedPoi = false,
  }) {
    return MapLoaded(
      pois: pois ?? this.pois,
      selectedPoi: clearSelectedPoi ? null : (selectedPoi ?? this.selectedPoi),
    );
  }

  @override
  List<Object?> get props => [pois, selectedPoi];
}

class MapError extends MapState {
  final String message;

  const MapError(this.message);

  @override
  List<Object?> get props => [message];
}