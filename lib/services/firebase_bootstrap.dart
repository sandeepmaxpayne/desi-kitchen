import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

import '../firebase_options.dart';

class FirebaseBootstrap {
  static Future<void> initialize() async {
    try {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
    } on UnsupportedError {
      rethrow;
    } catch (error, stackTrace) {
      debugPrint('Firebase initialization skipped: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }

  static bool get hasPlaceholderConfig {
    final options = DefaultFirebaseOptions.currentPlatform;
    return <String>[
      options.apiKey,
      options.appId,
      options.messagingSenderId,
      options.projectId,
      options.storageBucket ?? '',
    ].any((value) => value.startsWith('REPLACE_'));
  }
}
