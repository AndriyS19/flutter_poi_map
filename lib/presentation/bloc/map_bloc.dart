import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_maps/domain/usecases/clear_data_usecase.dart';
import '../../../domain/usecases/get_pois_usecase.dart';
import 'map_event.dart';
import 'map_state.dart';

class MapBloc extends Bloc<MapEvent, MapState> {
  final GetPoisUseCase getPoisUseCase;
  final ClearPoisUseCase clearPoisUseCase;

  MapBloc(this.getPoisUseCase, this.clearPoisUseCase) : super(MapInitial()) {
    on<LoadPoisEvent>(_onLoadPois);
    on<PoiSelectedEvent>(_onPoiSelected);
    on<ClearSelectedPoiEvent>(_onClearSelectedPoi);
    on<ClearAllPoisEvent>(_onClearAllPois);

    add(LoadPoisEvent());
  }

  Future<void> _onLoadPois(LoadPoisEvent event, Emitter<MapState> emit) async {
    emit(MapLoading());
    try {
      final pois = await getPoisUseCase();
      emit(MapLoaded(pois: pois));
    } catch (e) {
      emit(MapError('Failed to load POIs: ${e.toString()}'));
    }
  }

  void _onPoiSelected(PoiSelectedEvent event, Emitter<MapState> emit) {
    final currentState = state;
    if (currentState is MapLoaded) {
      emit(currentState.copyWith(selectedPoi: event.poi));
    }
  }

  void _onClearSelectedPoi(ClearSelectedPoiEvent event, Emitter<MapState> emit) {
    final currentState = state;
    if (currentState is MapLoaded) {
      emit(currentState.copyWith(clearSelectedPoi: true));
    }
  }

  Future<void> _onClearAllPois(ClearAllPoisEvent event, Emitter<MapState> emit) async {
    final currentState = state;
    if (currentState is MapLoaded) {
      try {
        await clearPoisUseCase();
        emit(currentState.copyWith(pois: [], clearSelectedPoi: true));
      } catch (e) {
        emit(MapError('Failed to clear POIs: ${e.toString()}'));
      }
    }
  }
}
