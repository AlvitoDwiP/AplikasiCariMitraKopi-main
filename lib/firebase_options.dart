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
        return windows;
      case TargetPlatform.linux:
        return linux;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not configured for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCjXnaj2rVKjLygB7GQKUS7yruF4ye18hg',
    appId: '1:572552147207:web:40bb2d73384273e11ad5a2',
    messagingSenderId: '572552147207',
    projectId: 'findfeapps',
    authDomain: 'findfeapps.firebaseapp.com',
    storageBucket: 'findfeapps.appspot.com',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCjXnaj2rVKjLygB7GQKUS7yruF4ye18hg',
    appId: '1:572552147207:android:40bb2d73384273e11ad5a2',
    messagingSenderId: '572552147207',
    projectId: 'findfeapps',
    storageBucket: 'findfeapps.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCjXnaj2rVKjLygB7GQKUS7yruF4ye18hg',
    appId: '1:572552147207:ios:40bb2d73384273e11ad5a2',
    messagingSenderId: '572552147207',
    projectId: 'findfeapps',
    storageBucket: 'findfeapps.appspot.com',
    iosBundleId: 'com.example.server_coba',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyCjXnaj2rVKjLygB7GQKUS7yruF4ye18hg',
    appId: '1:572552147207:ios:40bb2d73384273e11ad5a2',
    messagingSenderId: '572552147207',
    projectId: 'findfeapps',
    storageBucket: 'findfeapps.appspot.com',
    iosBundleId: 'com.example.server_coba',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyCjXnaj2rVKjLygB7GQKUS7yruF4ye18hg',
    appId: '1:572552147207:web:40bb2d73384273e11ad5a2',
    messagingSenderId: '572552147207',
    projectId: 'findfeapps',
    authDomain: 'findfeapps.firebaseapp.com',
    storageBucket: 'findfeapps.appspot.com',
  );

  static const FirebaseOptions linux = FirebaseOptions(
    apiKey: 'AIzaSyCjXnaj2rVKjLygB7GQKUS7yruF4ye18hg',
    appId: '1:572552147207:web:40bb2d73384273e11ad5a2',
    messagingSenderId: '572552147207',
    projectId: 'findfeapps',
    authDomain: 'findfeapps.firebaseapp.com',
    storageBucket: 'findfeapps.appspot.com',
  );
}
