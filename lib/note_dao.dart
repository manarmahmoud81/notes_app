// // note_dao.dart
// import 'package:floor/floor.dart';
// import 'node_class.dart';
//
// @dao
// abstract class NoteDao {
//   @Query('SELECT * FROM notes ORDER BY id DESC')
//   Stream<List<NoteModel>> getAllNotes();
//
//   @insert
//   Future<int> insertNote(NoteModel note);
//
//   @update
//   Future<void> updateNote(NoteModel note);
//
//   @delete
//   Future<void> deleteNote(NoteModel note);
//
//   @Query('DELETE FROM notes')
//   Future<void> deleteAllNotes();
//
//   @Query('UPDATE notes SET latitude = :lat, longitude = :long WHERE id = :id')
//   Future<void> updateNoteLocation(int id, double lat, double long);
// }




import 'package:floor/floor.dart';
import 'node_class.dart';

@dao
abstract class NoteDao {
  @Query('SELECT * FROM notes ORDER BY id DESC')
  Stream<List<NoteModel>> getAllNotes();

  @insert
  Future<int> insertNote(NoteModel note);

  @update
  Future<void> updateNote(NoteModel note);

  @delete
  Future<void> deleteNote(NoteModel note);

  @Query('DELETE FROM notes')
  Future<void> deleteAllNotes();

  // 🔹 تحديث الموقع فقط حسب ID
  @Query('UPDATE notes SET latitude = :lat, longitude = :long WHERE id = :id')
  Future<void> updateNoteLocation(int id, double lat, double long);
}
