import '../entities/poi_entity.dart';
import '../repositories/poi_repository_interface.dart';

class GetPoisUseCase {
  final PoiRepositoryInterface repository;

  GetPoisUseCase(this.repository);

  Future<List<PoiEntity>> call() async {
    return await repository.getPois();
  }
}