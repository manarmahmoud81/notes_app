// import 'package:flutter/material.dart';
// import '../../app_database.dart';
// import '../../node_class.dart';
// import 'custom_note_item.dart';
//
//
// class NoteListView extends StatelessWidget {
//   const NoteListView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return FutureBuilder(
//       future: NoteDatabase.getInstance(),
//       builder: (context, AsyncSnapshot dbSnapshot) {
//         if (!dbSnapshot.hasData) {
//           return const Center(child: CircularProgressIndicator());
//         }
//
//         final db = dbSnapshot.data!;
//
//         return StreamBuilder<List<NoteModel>>(
//           stream: db.noteDao.getAllNotes(),
//           builder: (context, snapshot) {
//             if (!snapshot.hasData) {
//               return const Center(child: CircularProgressIndicator());
//             }
//
//             final notes = snapshot.data!;
//
//             if (notes.isEmpty) {
//               return const Center(child: Text("No notes yet"));
//             }
//
//             return ListView.builder(
//               itemCount: notes.length,
//               itemBuilder: (context, index) {
//                 return Padding(
//                   padding: const EdgeInsets.symmetric(vertical: 6),
//                   child: NoteItem(note: notes[index]),
//                 );
//               },
//             );
//           },
//         );
//       },
//     );
//   }
// }
//
//


//
// import 'package:flutter/material.dart';
// import 'package:shake/shake.dart';
// import '../../app_database.dart';
// import '../../node_class.dart';
// import 'custom_note_item.dart';
//
// class NoteListView extends StatefulWidget {
//   const NoteListView({super.key});
//
//   @override
//   State<NoteListView> createState() => _NoteListViewState();
// }
//
// class _NoteListViewState extends State<NoteListView> {
//   List<NoteModel> deletedNotes = []; // عشان Undo
//
//   ShakeDetector? detector;
//
//   @override
//   void initState() {
//     super.initState();
//
//     // إعداد Shake detector
//     detector = ShakeDetector.autoStart(
//       onPhoneShake: (_) {
//         _deleteAllNotes();
//       },
//     );
//   }
//
//   @override
//   void dispose() {
//     detector?.stopListening();
//     super.dispose();
//   }
//
//   void _deleteAllNotes() async {
//     final db = await NoteDatabase.getInstance();
//     final currentNotes = await db.noteDao.getAllNotes().first;
//
//     if (currentNotes.isEmpty) return;
//
//     // خزني النسخة القديمة عشان Undo
//     deletedNotes = List.from(currentNotes);
//
//     // مسح كل النوتات
//     for (var note in currentNotes) {
//       await db.noteDao.deleteNote(note);
//     }
//
//     // SnackBar مع Undo
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: const Text('All notes deleted'),
//         action: SnackBarAction(
//           label: 'Undo',
//           onPressed: () async {
//             for (var note in deletedNotes) {
//               await db.noteDao.insertNote(note);
//             }
//             setState(() {}); // إعادة تحميل الـ StreamBuilder
//           },
//         ),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return FutureBuilder(
//       future: NoteDatabase.getInstance(),
//       builder: (context, AsyncSnapshot dbSnapshot) {
//         if (!dbSnapshot.hasData) {
//           return const Center(child: CircularProgressIndicator());
//         }
//
//         final db = dbSnapshot.data!;
//
//         return StreamBuilder<List<NoteModel>>(
//           stream: db.noteDao.getAllNotes(),
//           builder: (context, snapshot) {
//             if (!snapshot.hasData) {
//               return const Center(child: CircularProgressIndicator());
//             }
//
//             final notes = snapshot.data!;
//
//             if (notes.isEmpty) {
//               return const Center(child: Text("No notes yet"));
//             }
//
//             return ListView.builder(
//               itemCount: notes.length,
//               itemBuilder: (context, index) {
//                 return Padding(
//                   padding: const EdgeInsets.symmetric(vertical: 6),
//                   child: NoteItem(note: notes[index]),
//                 );
//               },
//             );
//           },
//         );
//       },
//     );
//   }
// }





import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shake/shake.dart';
import '../../app_database.dart';
import '../../node_class.dart';
import 'custom_note_item.dart';

// 🔹 Controller مدمج داخل نفس الملف
class NoteListController extends GetxController {
  var notesList = <Rx<NoteModel>>[].obs; // Reactive list للنوتات
  var deletedNotes = <NoteModel>[].obs;
  ShakeDetector? detector;

  @override
  void onInit() {
    super.onInit();
    _loadNotes();

    // Shake detector لمسح كل النوتات
    detector = ShakeDetector.autoStart(onPhoneShake: (_) => deleteAllNotes());
  }

  @override
  void onClose() {
    detector?.stopListening();
    super.onClose();
  }

  void _loadNotes() async {
    final db = await NoteDatabase.getInstance();
    db.noteDao.getAllNotes().listen((notes) {
      // حول كل NoteModel إلى Rx<NoteModel>
      notesList.value = notes.map((note) => note.obs).toList();
    });
  }

  // 🔹 حذف كل النوتات مع Undo
  void deleteAllNotes() async {
    if (notesList.isEmpty) return;

    final db = await NoteDatabase.getInstance();
    deletedNotes.assignAll(notesList.map((n) => n.value));

    for (var note in notesList) {
      await db.noteDao.deleteNote(note.value);
    }

    notesList.clear(); // UI يتحدث فورًا

    Get.snackbar(
      'Deleted',
      'All notes deleted',
      snackPosition: SnackPosition.BOTTOM,
      mainButton: TextButton(
        onPressed: () async {
          for (var note in deletedNotes) {
            await db.noteDao.insertNote(note);
          }
        },
        child: const Text('Undo'),
      ),
    );
  }

  // 🔹 حذف نوتة واحدة
  Future<void> deleteNote(Rx<NoteModel> note) async {
    final db = await NoteDatabase.getInstance();
    await db.noteDao.deleteNote(note.value);
    notesList.remove(note);
  }

  // 🔹 تحديث نوتة واحدة
  Future<void> updateNote(Rx<NoteModel> note, NoteModel updatedNote) async {
    final db = await NoteDatabase.getInstance();
    await db.noteDao.updateNote(updatedNote);
    note.value = updatedNote;
  }
}

// 🔹 NoteListView
class NoteListView extends StatelessWidget {
  NoteListView({super.key});
  final controller = Get.put(NoteListController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final notes = controller.notesList;

      if (notes.isEmpty) {
        return const Center(child: Text("No notes yet"));
      }

      return ListView.builder(
        itemCount: notes.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: NoteItem(
              note: notes[index],
              controller: controller, // نرسل الـ controller عشان delete/update
            ),
          );
        },
      );
    });
  }
}
