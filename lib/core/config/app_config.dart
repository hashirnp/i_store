import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';

@Singleton()
class AppConfig {
  String get splashImage {
    switch (appFlavor) {
      case 'staging':
        return 'assets/icons/staging/staging.png';
      case 'production':
      default:
        return 'assets/icons/production/production.png';
    }
  }
}
