import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:notes_app/views/edit_notes_view.dart';
import '../../node_class.dart';
import '../../app_database.dart';

class NoteItem extends StatelessWidget {
  final NoteModel note;
  const NoteItem({super.key, required this.note});

  @override
  Widget build(BuildContext context) {

    DateTime noteDate = DateTime.tryParse(note.date) ?? DateTime.now();


    String formattedDate = DateFormat('dd/MM/yyyy h:mm a').format(noteDate);

    return GestureDetector(
      onTap: () {

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => EditNotesView(note: note),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey.shade300,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Row: Location icon + Column (Title + Content) + Delete icon
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                IconButton(
                  onPressed: () {
                    print("Location icon pressed for note: ${note.title}");
                  },
                  icon: const Icon(
                    Icons.location_on,
                    color: Colors.blue,
                    size: 24,
                  ),
                ),

                const SizedBox(width: 4),


                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        note.title,
                        style: const TextStyle(
                            fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        note.content,
                        style: const TextStyle(fontSize: 18),
                      ),
                    ],
                  ),
                ),


                IconButton(
                  onPressed: () async {
                    final db = await NoteDatabase.getInstance();
                    await db.noteDao.deleteNote(note);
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
  }
}
