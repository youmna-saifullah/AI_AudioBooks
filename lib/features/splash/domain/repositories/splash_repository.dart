import '../entities/splash_content.dart';

abstract class SplashRepository {
  Future<SplashContent> getSplashContent();
}
