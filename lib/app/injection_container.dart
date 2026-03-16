import 'package:get_it/get_it.dart';
import '../core/providers/theme_provider.dart';
import 'package:image_picker/image_picker.dart';
import '../core/services/network/network_service.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import '../core/services/image picker/image_picker_service.dart';
import '../core/services/local storage/local_storage_service.dart';
import '../features/splash/splash_di.dart';
final di = GetIt.instance;
Future<void> initializeDependencies() async {
  // Local Storage Service
  di.registerLazySingleton<LocalStorageService>(() => LocalStorageService());
  // Image Picker Service
  di.registerLazySingleton<ImagePickerService>(
    () => ImagePickerService(picker: ImagePicker()),
  );
  // Connectivity
  di.registerLazySingleton(() => Connectivity());
  // Network Service
  di.registerLazySingleton<NetworkService>(() => NetworkService(di()));
  // Theme Provider Registering
  di.registerLazySingleton(() => ThemeProvider());

  // Splash feature dependencies
  SplashDi().init();
}
