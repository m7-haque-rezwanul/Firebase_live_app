// // import 'package:flutter/material.dart';
// // import 'package:firebase_core/firebase_core.dart';
// // import 'package:live_score_app/app.dart';
// // import 'package:live_score_app/fcm_service.dart';
// // import 'firebase_options.dart';
// //
// // Future<void> main() async{
// //   WidgetsFlutterBinding.ensureInitialized();
// //   await Firebase.initializeApp(
// //     options: DefaultFirebaseOptions.currentPlatform,
// //   );
// //   FCMservice.initialize();
// //   print(await FCMservice.getToken());
// //   runApp(const FootballLiveScoreApp());
// // }
//
// import 'package:flutter/foundation.dart' show kIsWeb;
// import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:live_score_app/app.dart';
// import 'package:live_score_app/fcm_service.dart';
// import 'firebase_options.dart';
//
// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//
//   await Firebase.initializeApp(
//     options: DefaultFirebaseOptions.currentPlatform,
//   );
//
//   // Only initialize FCM on non-web platforms for now
//   if (!kIsWeb) {
//     await FCMservice.initialize();
//     print(await FCMservice.getToken());
//   }
//
//   runApp(const FootballLiveScoreApp());
// }


import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

import 'app.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase for this project
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

