import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class DefaultFirebaseOptions {
  static FirebaseOptions get web => const FirebaseOptions(
        apiKey: 'AIzaSyDbrUhgp4EpnsHKbs-eZVlV5j9ZOkKAVdg',
        authDomain: 'revoitech-1bbb2.firebaseapp.com',
        projectId: 'revoitech-1bbb2',
        storageBucket: 'revoitech-1bbb2.firebasestorage.app',
        messagingSenderId: '1096338885360',
        appId: '1:1096338885360:web:5d4c37937733c262cc5035',
        measurementId: 'G-X4WE5PH1CZ',
      );

  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    throw UnsupportedError(
      'DefaultFirebaseOptions are only supported on web. ' 
      'Call Firebase.initializeApp() without options on native platforms.',
    );
  }
}
