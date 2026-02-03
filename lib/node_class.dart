import 'package:floor/floor.dart';

@Entity(tableName: 'notes')
class NoteModel {
  @primaryKey
  final int? id;

  final String title;
  final String content;
  final String date;
  final String? location;

  NoteModel({
    this.id,
    required this.title,
    required this.content,
    required this.date,
    this.location,
  });

  NoteModel copyWith({
    int? id,
    String? title,
    String? content,
    String? date,
    String? location,
  }) {
    return NoteModel(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      date: date ?? this.date,
      location: location ?? this.location,
    );
  }
}
