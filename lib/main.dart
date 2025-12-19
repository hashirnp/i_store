import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:i_store/core/di/service_locator.dart';
import 'package:i_store/firebase_options.dart';

import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const App());
}
