// // views/notes_view.dart
// import 'package:flutter/material.dart';
// import 'package:notes_app/views/widgets/add_note_bottom_sheet.dart';
// import 'package:notes_app/views/widgets/notes_view_body.dart';
// import '../../app_database.dart';
//
// class NotesView extends StatelessWidget {
//   const NotesView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       floatingActionButton: FloatingActionButton(
//         backgroundColor: Colors.grey.shade300,
//         onPressed: () async {
//           final result = await showModalBottomSheet(
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(16),
//             ),
//             context: context,
//             isScrollControlled: true,
//             builder: (_) =>  AddNoteBottomSheet(),
//           );
//
//           // result null لو المستخدم ضغط back أو لم يختار حفظ
//           if (result != null && result["useLocation"] == true) {
//             final noteId = result["noteId"];
//             final double lat = 30.0444;
//             final double long = 31.2357;
//
//             final db = await NoteDatabase.getInstance();
//             await db.noteDao.updateNoteLocation(noteId, lat, long);
//           }
//         },
//         child: const Icon(Icons.add, color: Colors.black),
//       ),
//       body: const NotesViewBody(),
//     );
//   }
// }
//
//
//
//




import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'widgets/add_note_bottom_sheet.dart';
import 'widgets/notes_view_body.dart';
import '../app_database.dart';

class NotesView extends StatelessWidget {
  const NotesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.grey.shade300,
        onPressed: () async {
          final result = await showModalBottomSheet(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            context: context,
            isScrollControlled: true,
            builder: (_) => AddNoteBottomSheet(),
          );

          // result null لو المستخدم ضغط back أو لم يختار حفظ
          if (result != null && result["useLocation"] == true) {
            final noteId = result["noteId"];
            final double lat = 30.0444;
            final double long = 31.2357;

            final db = await NoteDatabase.getInstance();
            await db.noteDao.updateNoteLocation(noteId, lat, long);
          }
        },
        child: const Icon(Icons.add, color: Colors.black),
      ),
      body: const NotesViewBody(),
    );
  }
}
