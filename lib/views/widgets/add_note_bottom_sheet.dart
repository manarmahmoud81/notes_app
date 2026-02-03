import 'package:flutter/material.dart';
import '../../app_database.dart';
import '../../node_class.dart';
import 'custom_bottom.dart';
import 'custom_text_field.dart';

class AddNoteBottomSheet extends StatefulWidget {
  const AddNoteBottomSheet({super.key});

  @override
  State<AddNoteBottomSheet> createState() => _AddNoteBottomSheetState();
}

class _AddNoteBottomSheetState extends State<AddNoteBottomSheet> {
  final titleController = TextEditingController();
  final contentController = TextEditingController();
  bool useLocation = false;

  Future<void> saveNote() async {
    if (titleController.text.isEmpty || contentController.text.isEmpty) return;

    final db = await NoteDatabase.getInstance();

    final note = NoteModel(
      title: titleController.text,
      content: contentController.text,
      date: DateTime.now().toString(),
      location: useLocation ? "User Location" : null,
    );

    await db.noteDao.insertNote(note);
    Navigator.pop(context);
  }

  void toggleUseLocation() {
    setState(() {
      useLocation = !useLocation;
    });
    print("Use Location: $useLocation");
  }

  void onTextButtonPressed() {

    print("TextButton pressed!");
  }

  void onIconPressed() {

    print("Location Icon pressed!");
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: MediaQuery.of(context).viewInsets.add(const EdgeInsets.all(16)),
      child: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 32),
            CustomTextField(hint: 'Note Title', controller: titleController),
            const SizedBox(height: 16),

            // Row جديد للـ Checkbox + TextButton + IconButton
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Checkbox
                Checkbox(
                  value: useLocation,
                  onChanged: (v) => toggleUseLocation(),
                ),

                // TextButton
                TextButton(
                  onPressed: onTextButtonPressed,
                  child: const Text("Use Location"),
                ),

                // IconButton
                IconButton(
                  onPressed: onIconPressed,
                  icon: const Icon(
                    Icons.location_on,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),
            CustomTextField(
              hint: 'Content',
              maxLines: 5,
              controller: contentController,
            ),
            const SizedBox(height: 32),
            CustomBottom(onTap: saveNote),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
