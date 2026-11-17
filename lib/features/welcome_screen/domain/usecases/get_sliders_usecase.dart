import '../entities/slider_entity.dart';
import '../repositories/clean_kathmandu_repository.dart';

class GetSlidersUseCase {
  final CleanKathmanduRepository repository;

  GetSlidersUseCase(this.repository);

  Future<List<SliderEntity>> call() {
    return repository.getSliders();
  }
}
