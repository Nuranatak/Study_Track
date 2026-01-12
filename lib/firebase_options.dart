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
    apiKey: 'AIzaSyA0A1axz1X1Hp-PBgUaQLXDqJ7U82vVKRs',
    appId: '1:691698668364:web:49db8b14b4177a00c7f5e9',
    messagingSenderId: '691698668364',
    projectId: 'studytrack-787cf',
    authDomain: 'studytrack-787cf.firebaseapp.com',
    storageBucket: 'studytrack-787cf.firebasestorage.app',
    measurementId: 'G-KMHBR03RKC',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBUBelVinxJ67Cm_B8OYSEuDrfq5U21BK8',
    appId: '1:691698668364:android:3b320db0b8969bf8c7f5e9',
    messagingSenderId: '691698668364',
    projectId: 'studytrack-787cf',
    storageBucket: 'studytrack-787cf.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBd_voyHw74rcO8VUtLXXH0sgyGWfGXvC4',
    appId: '1:691698668364:ios:1a8213a687ff5a55c7f5e9',
    messagingSenderId: '691698668364',
    projectId: 'studytrack-787cf',
    storageBucket: 'studytrack-787cf.firebasestorage.app',
    iosBundleId: 'com.example.studyTrack',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'YOUR_MACOS_API_KEY',
    appId: 'YOUR_MACOS_APP_ID',
    messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
    projectId: 'YOUR_PROJECT_ID',
    storageBucket: 'YOUR_PROJECT_ID.appspot.com',
    iosBundleId: 'com.example.studyTrack',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'YOUR_WINDOWS_API_KEY',
    appId: 'YOUR_WINDOWS_APP_ID',
    messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
    projectId: 'YOUR_PROJECT_ID',
    storageBucket: 'YOUR_PROJECT_ID.appspot.com',
  );
}