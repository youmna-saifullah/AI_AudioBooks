import 'app/app_name.dart';
import 'app/injection_container.dart';
import 'core/utils/system_utils.dart';
import 'package:flutter/material.dart';
import 'core/config/responsive_config.dart';
import 'core/services/logger/logger_service.dart';

void main() async {
  // Ensure flutter bindings are initialized.
  WidgetsFlutterBinding.ensureInitialized();

  // Log app start
  LoggerService(className: 'main').info('App Starting...');

  // Set system styles
  SystemUtils.setDefaultSystemUI();

  // Lock orientation
  await SystemUtils.lockOrientation();

  // Initializing dependencies
  await initializeDependencies();

  runApp(
    const ResponsiveProvider(
      mobileSize: Size(360, 800),
      tabletSize: Size(800, 1280),
      isDebugPrint: true,
      child: AppName(),
    ),
  );
}
