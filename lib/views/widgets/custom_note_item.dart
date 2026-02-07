// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:url_launcher/url_launcher.dart';
//
// import '../../app_database.dart';
// import '../../node_class.dart';
// import '../edit_notes_view.dart';
//
// class NoteItem extends StatelessWidget {
//   final NoteModel note;
//   const NoteItem({super.key, required this.note});
//
//   @override
//   Widget build(BuildContext context) {
//     DateTime noteDate = DateTime.tryParse(note.date) ?? DateTime.now();
//     String formattedDate = DateFormat('dd/MM/yyyy HH:mm').format(noteDate);
//
//     return GestureDetector(
//       onTap: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (_) => EditNotesView(note: note),
//           ),
//         );
//       },
//       child: Container(
//         margin: const EdgeInsets.symmetric(vertical: 6),
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: Colors.grey.shade200,
//           borderRadius: BorderRadius.circular(16),
//           boxShadow: const [
//             BoxShadow(
//               color: Colors.black12,
//               blurRadius: 6,
//               offset: Offset(0, 3),
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 if (note.latitude != null && note.longitude != null)
//                   IconButton(
//                     icon: const Icon(
//                       Icons.location_on,
//                       color: Colors.blue,
//                     ),
//                     onPressed: () async {
//                       final lat = note.latitude!;
//                       final lng = note.longitude!;
//
//                       final uri = Uri.parse(
//                         'https://www.google.com/maps/search/?api=1&query=$lat,$lng',
//                       );
//
//                       if (await canLaunchUrl(uri)) {
//                         await launchUrl(
//                           uri,
//                           mode: LaunchMode.externalApplication,
//                         );
//                       }
//                     },
//                   ),
//                 const SizedBox(width: 4),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         note.title,
//                         style: const TextStyle(
//                           fontSize: 22,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         note.content,
//                         style: const TextStyle(fontSize: 18),
//                       ),
//                     ],
//                   ),
//                 ),
//                 IconButton(
//                   onPressed: () async {
//                     final db = await NoteDatabase.getInstance();
//                     await db.noteDao.deleteNote(note);
//                   },
//                   icon: const Icon(
//                     Icons.delete,
//                     color: Colors.red,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 8),
//             Align(
//               alignment: Alignment.centerRight,
//               child: Text(
//                 formattedDate,
//                 style: const TextStyle(color: Colors.black54),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }




import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../app_database.dart';
import '../../node_class.dart';
import '../edit_notes_view.dart';
import 'note_list_view.dart'; // لو NoteListController موجود هنا

class NoteItem extends StatelessWidget {
  final Rx<NoteModel> note;
  final NoteListController controller;

  const NoteItem({super.key, required this.note, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final currentNote = note.value;
      DateTime noteDate = DateTime.tryParse(currentNote.date) ?? DateTime.now();
      String formattedDate = DateFormat('dd/MM/yyyy HH:mm').format(noteDate);

      return GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => EditNotesView(note: currentNote),
            ),
          );
        },
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 6),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3)),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //  أيقونة الموقع لو موجود
                  if (currentNote.latitude != null && currentNote.longitude != null)
                    IconButton(
                      icon: const Icon(Icons.location_on, color: Colors.blue),
                      onPressed: () async {
                        final lat = currentNote.latitude!;
                        final lng = currentNote.longitude!;
                        final uri = Uri.parse(
                          'https://www.google.com/maps/search/?api=1&query=$lat,$lng',
                        );
                        if (await canLaunchUrl(uri)) {
                          await launchUrl(uri, mode: LaunchMode.externalApplication);
                        }
                      },
                    ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          currentNote.title,
                          style: const TextStyle(
                              fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          currentNote.content,
                          style: const TextStyle(fontSize: 18),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () async {
                      final deleted = currentNote; // خزني النوتة قبل الحذف

                      await controller.deleteNote(note); // احذف النوتة

                      Get.snackbar(
                        'Deleted',
                        'Note "${deleted.title}" deleted',
                        snackPosition: SnackPosition.TOP,
                        mainButton: TextButton(
                          onPressed: () async {
                            final db = await NoteDatabase.getInstance();
                            await db.noteDao.insertNote(deleted);
                            controller.notesList.add(deleted.obs); // ارجع النوتة للقائمة
                          },
                          child: const Text(
                            'Undo',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                        backgroundColor: Colors.black87,
                        colorText: Colors.white,
                        margin: const EdgeInsets.all(16),
                        borderRadius: 8,
                      );
                    },
                    icon: const Icon(Icons.delete, color: Colors.red),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  formattedDate,
                  style: const TextStyle(color: Colors.black54),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
