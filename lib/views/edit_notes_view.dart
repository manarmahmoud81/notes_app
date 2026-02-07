// import 'package:flutter/material.dart';
// import 'package:notes_app/views/widgets/custom_bottom.dart';
// import 'package:notes_app/views/widgets/custom_text_field.dart';
// import '../../node_class.dart';
// import '../../app_database.dart';
//
// class EditNotesView extends StatefulWidget {
//   final NoteModel note;
//   const EditNotesView({super.key, required this.note});
//
//   @override
//   State<EditNotesView> createState() => _EditNotesViewState();
// }
//
// class _EditNotesViewState extends State<EditNotesView> {
//   late TextEditingController titleController;
//   late TextEditingController contentController;
//
//   @override
//   void initState() {
//     super.initState();
//     titleController = TextEditingController(text: widget.note.title);
//     contentController = TextEditingController(text: widget.note.content);
//   }
//
//   Future<void> updateNote() async {
//     final db = await NoteDatabase.getInstance();
//
//     final updatedNote = widget.note.copyWith(
//       title: titleController.text,
//       content: contentController.text,
//     );
//
//     await db.noteDao.updateNote(updatedNote);
//     Navigator.pop(context);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Edit Note')),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
//         child: Column(
//           children: [
//             CustomTextField(hint: 'Title', controller: titleController),
//             const SizedBox(height: 16),
//             CustomTextField(hint: 'Content', controller: contentController, maxLines: 5),
//             const SizedBox(height: 32),
//             CustomBottom(onTap: updateNote),
//           ],
//         ),
//       ),
//     );
//   }
// }
//



import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:notes_app/views/widgets/custom_bottom.dart';
import 'package:notes_app/views/widgets/custom_text_field.dart';
import '../../app_database.dart';
import '../../node_class.dart';


class EditNotesController extends GetxController {
  final NoteModel note;
  late final TextEditingController titleController;
  late final TextEditingController contentController;

  EditNotesController(this.note) {
    titleController = TextEditingController(text: note.title);
    contentController = TextEditingController(text: note.content);
  }

  Future<void> updateNote(BuildContext context) async {
    final db = await NoteDatabase.getInstance();
    final updatedNote = note.copyWith(
      title: titleController.text,
      content: contentController.text,
    );
    await db.noteDao.updateNote(updatedNote);
    Navigator.pop(context);
  }
}

class EditNotesView extends StatelessWidget {
  final NoteModel note;
  EditNotesView({super.key, required this.note}) {
    Get.put(EditNotesController(note));
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<EditNotesController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Note')),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        child: Column(
          children: [
            CustomTextField(hint: 'Title', controller: controller.titleController),
            const SizedBox(height: 16),
            CustomTextField(hint: 'Content', controller: controller.contentController, maxLines: 5),
            const SizedBox(height: 32),
            CustomBottom(onTap: () => controller.updateNote(context)),
          ],
        ),
      ),
    );
  }
}
