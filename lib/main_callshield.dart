import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yourcallyourrule/apps/callshield/callshield_app.dart';
import 'package:yourcallyourrule/core/coordinator/package_connectors_initializer.dart';
import 'package:yourcallyourrule/data/database/database_service.dart';
import 'package:yourcallyourrule/features/common/error/logger.dart';
import 'package:yourcallyourrule/features/common/services/firebase_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Mount shared 33+ package connectors
  initPackageConnectors();

  try {
    final firebaseService = FirebaseService();
    unawaited(
      firebaseService.initialize().then((_) {
        firebaseService.logAppOpen();
      }).catchError((e) {
        debugPrint('Firebase init error: $e');
      }),
    );
    AppLogger.initialize();
    await DatabaseService.instance.initialize();
  } catch (e) {
    debugPrint('CallShield initialization warning: $e');
  }

  runApp(
    const ProviderScope(
      child: CallShieldApp(),
    ),
  );
}
