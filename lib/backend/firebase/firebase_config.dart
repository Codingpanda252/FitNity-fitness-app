import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyB3CkZjC4NY6b2TOMVPRDyA2tJVElYjBLM",
            authDomain: "hackathon-dvbazf.firebaseapp.com",
            projectId: "hackathon-dvbazf",
            storageBucket: "hackathon-dvbazf.firebasestorage.app",
            messagingSenderId: "967573194759",
            appId: "1:967573194759:web:c33cca2b23bdf494c482a2"));
  } else {
    await Firebase.initializeApp();
  }
}
