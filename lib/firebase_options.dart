import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    } else if (defaultTargetPlatform == TargetPlatform.android) {
      return android;
    } else {
      throw UnsupportedError(
        'DefaultFirebaseOptions are not supported for this platform.',
      );
    }
  }

  /// 🔹 ANDROID CONFIG
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'YOUR_ANDROID_API_KEY',
    appId: '1:208085687392:android:bb22aa0b7865a8643b7705',
    messagingSenderId: '208085687392',
    projectId: 'task-manager-ab2a0',
    storageBucket: 'task-manager-ab2a0.appspot.com',
  );

  /// 🔹 WEB CONFIG
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'YOUR_WEB_API_KEY',
    appId: '1:208085687392:android:bb22aa0b7865a8643b7705',
    messagingSenderId: '208085687392',
    projectId: 'task-manager-ab2a0',
    authDomain: 'task-manager-ab2a0.firebaseapp.com',
    storageBucket: 'task-manager-ab2a0.appspot.com',
  );
}
