import 'package:get_it/get_it.dart';
import 'data/repositories/splash_repository_impl.dart';
import 'domain/repositories/splash_repository.dart';
import 'domain/usecases/get_splash_content_usecase.dart';

class SplashDi {
  final GetIt _di = GetIt.instance;

  void init() {
    if (!_di.isRegistered<SplashRepository>()) {
      _di.registerLazySingleton<SplashRepository>(() => SplashRepositoryImpl());
    }

    if (!_di.isRegistered<GetSplashContentUseCase>()) {
      _di.registerLazySingleton<GetSplashContentUseCase>(
        () => GetSplashContentUseCase(_di<SplashRepository>()),
      );
    }
  }
}
