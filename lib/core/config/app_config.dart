import 'package:flutter/services.dart';
import 'package:i_store/core/const/strings.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@Singleton()
class AppConfig {
  SharedPreferences preferences;
  AppConfig(this.preferences);
  String get splashImage {
    switch (appFlavor) {
      case 'staging':
        return 'assets/icons/staging/staging.png';
      case 'production':
      default:
        return 'assets/icons/production/production.png';
    }
  }

  Future<bool> isOnboardingCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(StringConstants.onboardingKey) ?? false;
  }

  Future<void> setOnboardingCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(StringConstants.onboardingKey, true);
  }
}
