import 'package:test_maps/data/repositories/poi_repository.dart';

class ClearPoisUseCase {
  final PoiRepository repository;

  ClearPoisUseCase(this.repository);

  Future<void> call() async {
    await repository.clearAllPois();
  }
}
