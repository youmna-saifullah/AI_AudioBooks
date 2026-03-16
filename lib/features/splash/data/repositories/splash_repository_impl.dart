import '../../domain/entities/splash_content.dart';
import '../../domain/repositories/splash_repository.dart';

class SplashRepositoryImpl implements SplashRepository {
  @override
  Future<SplashContent> getSplashContent() async {
    return const SplashContent(
      title: 'Welcome to AI AudioBooks.',
      // subtitle: 'Give a book and get a clear AI-powered summary with key ideas, highlights, and quick takeaways.',
    );
  }
}
