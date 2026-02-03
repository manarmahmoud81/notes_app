import 'package:floor/floor.dart';
import 'node_class.dart';

@dao
abstract class NoteDao {
  @Query('SELECT * FROM notes ORDER BY id DESC')
  Stream<List<NoteModel>> getAllNotes();

  @insert
  Future<void> insertNote(NoteModel note);

  @update
  Future<void> updateNote(NoteModel note);

  @delete
  Future<void> deleteNote(NoteModel note);

  @Query('DELETE FROM notes')
  Future<void> deleteAllNotes();
}
