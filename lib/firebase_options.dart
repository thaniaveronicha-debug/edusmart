import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCVChnDNx4VyaU9BQu492U-vNygKdcDuYk',
    appId: '1:1013309045272:web:b4baadc7783613e6e7616d',
    messagingSenderId: '1013309045272',
    projectId: 'edusmart-7',
    authDomain: 'edusmart-7.firebaseapp.com',
    storageBucket: 'edusmart-7.firebasestorage.app',
    measurementId: 'G-J6RWPB0N6Y',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyC7hDsvsxiSX4axjnI-c6JKEaPWdHnRQB0',
    appId: '1:1013309045272:android:33d1da3c80cfccb4e7616d',
    messagingSenderId: '1013309045272',
    projectId: 'edusmart-7',
    storageBucket: 'edusmart-7.firebasestorage.app',
  );
}
