import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for windows - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBZ6pGdXSkRl__Gq2Q-vy18oe9N2tQN88g',
    appId: '1:130602952110:web:b4c95e8bea47ef4b26143f',
    messagingSenderId: '130602952110',
    projectId: 'tijafinancials-3ac6f',
    storageBucket: 'tijafinancials-3ac6f.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBZ6pGdXSkRl__Gq2Q-vy18oe9N2tQN88g',
    appId: '1:130602952110:android:b4c95e8bea47ef4b26143f',
    messagingSenderId: '130602952110',
    projectId: 'tijafinancials-3ac6f',
    storageBucket: 'tijafinancials-3ac6f.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBZ6pGdXSkRl__Gq2Q-vy18oe9N2tQN88g',
    appId: '1:130602952110:ios:b4c95e8bea47ef4b26143f',
    messagingSenderId: '130602952110',
    projectId: 'tijafinancials-3ac6f',
    storageBucket: 'tijafinancials-3ac6f.firebasestorage.app',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyBZ6pGdXSkRl__Gq2Q-vy18oe9N2tQN88g',
    appId: '1:130602952110:ios:b4c95e8bea47ef4b26143f',
    messagingSenderId: '130602952110',
    projectId: 'tijafinancials-3ac6f',
    storageBucket: 'tijafinancials-3ac6f.firebasestorage.app',
  );
}
