import 'package:flutter/material.dart';
import '../../app_database.dart';
import '../../node_class.dart';
import 'custom_bottom.dart';
import 'custom_text_field.dart';


class EditNotesView extends StatefulWidget {
  const EditNotesView({super.key, required this.note});
  final NoteModel note;

  @override
  State<EditNotesView> createState() => _EditNotesViewState();
}

class _EditNotesViewState extends State<EditNotesView> {
  late TextEditingController titleController;
  late TextEditingController contentController;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.note.title);
    contentController = TextEditingController(text: widget.note.content);
  }

  Future<void> updateNote() async {
    final db = await NoteDatabase.getInstance();

    final updatedNote = widget.note.copyWith(
      title: titleController.text,
      content: contentController.text,
    );

    await db.noteDao.updateNote(updatedNote);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            const SizedBox(height: 70),
            const Text("Edit Note", style: TextStyle(fontSize: 26)),
            const SizedBox(height: 32),
            CustomTextField(hint: 'Note Title', controller: titleController),
            const SizedBox(height: 16),
            CustomTextField(
              hint: 'Content',
              maxLines: 5,
              controller: contentController,
            ),
            const SizedBox(height: 32),
            CustomBottom(onTap: updateNote),
          ],
        ),
      ),
    );
  }
}
