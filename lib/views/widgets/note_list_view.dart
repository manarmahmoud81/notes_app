import 'package:flutter/material.dart';
import '../../app_database.dart';
import '../../node_class.dart';
import 'custom_note_item.dart';


class NoteListView extends StatelessWidget {
  const NoteListView({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: NoteDatabase.getInstance(),
      builder: (context, AsyncSnapshot dbSnapshot) {
        if (!dbSnapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final db = dbSnapshot.data!;

        return StreamBuilder<List<NoteModel>>(
          stream: db.noteDao.getAllNotes(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final notes = snapshot.data!;

            if (notes.isEmpty) {
              return const Center(child: Text("No notes yet"));
            }

            return ListView.builder(
              itemCount: notes.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: NoteItem(note: notes[index]),
                );
              },
            );
          },
        );
      },
    );
  }
}
