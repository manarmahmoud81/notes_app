// // // main.dart
// // import 'package:flutter/material.dart';
// // import 'package:get/get.dart';
// // import 'app_database.dart';
// // import 'views/notes_view.dart';
// //
// // void main() async {
// //   WidgetsFlutterBinding.ensureInitialized();
// //   await NoteDatabase.getInstance();
// //   runApp(const MyApp());
// // }
// //
// // class MyApp extends StatelessWidget {
// //   const MyApp({super.key});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return GetMaterialApp(
// //       debugShowCheckedModeBanner: false,
// //       home: const NotesView(),
// //     );
// //   }
// // }
//
//
//
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'app_database.dart';
// import 'views/notes_view.dart';
//
// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await NoteDatabase.getInstance();
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return GetMaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: const NotesView(),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app_database.dart';
import 'db_helper.dart';
import 'views/notes_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  //  انسخي الداتابيز من assets أول مرة بس
  await DbHelper.copyDbFromAssetsIfNeeded();
  //  افتحي الداتابيز باستخدام Floor
  await NoteDatabase.getInstance();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: const NotesView(),
    );
  }
}
