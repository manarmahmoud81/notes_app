import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:notes_app/views/notes_view.dart';

import 'views/notes_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: NotesView(),
    );
  }
}
