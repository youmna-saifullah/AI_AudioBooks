import '../entities/splash_content.dart';
import '../repositories/splash_repository.dart';

class GetSplashContentUseCase {
  final SplashRepository _repository;

  GetSplashContentUseCase(this._repository);

  Future<SplashContent> call() {
    return _repository.getSplashContent();
  }
}
