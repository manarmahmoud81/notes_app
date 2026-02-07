// import 'package:floor/floor.dart';
//
// @Entity(tableName: 'notes')
// class NoteModel {
//   @PrimaryKey(autoGenerate: true)
//   final int? id;
//
//   final String title;
//   final String content;
//   final String date;
//   final double? latitude;
//   final double? longitude;
//
//   NoteModel({
//     this.id,
//     required this.title,
//     required this.content,
//     required this.date,
//     this.latitude,
//     this.longitude,
//   });
//
//   NoteModel copyWith({
//     int? id,
//     String? title,
//     String? content,
//     String? date,
//     double? latitude,
//     double? longitude,
//   }) {
//     return NoteModel(
//       id: id ?? this.id,
//       title: title ?? this.title,
//       content: content ?? this.content,
//       date: date ?? this.date,
//       latitude: latitude ?? this.latitude,
//       longitude: longitude ?? this.longitude,
//     );
//   }
// }




import 'package:floor/floor.dart';

@Entity(tableName: 'notes')
class NoteModel {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  final String title;
  final String content;
  final String date;
  final double? latitude;
  final double? longitude;

  NoteModel({
    this.id,
    required this.title,
    required this.content,
    required this.date,
    this.latitude,
    this.longitude,
  });

  // 🔹 دالة copyWith لتسهيل التحديثات
  NoteModel copyWith({
    int? id,
    String? title,
    String? content,
    String? date,
    double? latitude,
    double? longitude,
  }) {
    return NoteModel(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      date: date ?? this.date,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }
}
