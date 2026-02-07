// import 'package:flutter/material.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:get/get.dart';
// import '../../app_database.dart';
// import '../../node_class.dart';
// import 'custom_bottom.dart';
// import 'custom_text_field.dart';
//
// class AddNoteBottomSheet extends StatefulWidget {
//   const AddNoteBottomSheet({super.key});
//
//   @override
//   State<AddNoteBottomSheet> createState() => _AddNoteBottomSheetState();
// }
//
// class _AddNoteBottomSheetState extends State<AddNoteBottomSheet> {
//   final titleController = TextEditingController();
//   final contentController = TextEditingController();
//
//   bool useLocation = false;
//
//   // 🔹 تجيب اللوكيشن لو Checkbox متعلّم
//   Future<Position?> _getLocationIfNeeded() async {
//     if (!useLocation) return null;
//
//     bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) {
//       Get.snackbar('Error', 'Location services are disabled');
//       return null;
//     }
//
//     LocationPermission permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied) return null;
//     }
//
//     if (permission == LocationPermission.deniedForever) {
//       Get.snackbar('Error', 'Location permission permanently denied');
//       return null;
//     }
//
//     return await Geolocator.getCurrentPosition();
//   }
//
//   // 🔹 Save Note
//   Future<void> saveNote() async {
//     if (titleController.text.isEmpty || contentController.text.isEmpty) return;
//
//     final db = await NoteDatabase.getInstance();
//
//     double? lat;
//     double? long;
//
//     if (useLocation) {
//       final position = await _getLocationIfNeeded();
//       if (position != null) {
//         lat = position.latitude;
//         long = position.longitude;
//       }
//     }
//
//     final note = NoteModel(
//       title: titleController.text,
//       content: contentController.text,
//       date: DateTime.now().toString(),
//       latitude: lat,
//       longitude: long,
//     );
//
//     await db.noteDao.insertNote(note);
//     Navigator.pop(context);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: MediaQuery.of(context).viewInsets.add(const EdgeInsets.all(16)),
//       child: SingleChildScrollView(
//         child: Column(
//           children: [
//             const SizedBox(height: 32),
//
//             CustomTextField(
//               hint: 'Note Title',
//               controller: titleController,
//             ),
//
//             const SizedBox(height: 16),
//
//             Row(
//               children: [
//                 Checkbox(
//                   value: useLocation,
//                   onChanged: (value) {
//                     setState(() {
//                       useLocation = value ?? false;
//                     });
//                   },
//                 ),
//                 const Text(
//                   'Use location',
//                   style: TextStyle(fontSize: 16),
//                 ),
//               ],
//             ),
//
//             const SizedBox(height: 16),
//
//             CustomTextField(
//               hint: 'Content',
//               maxLines: 5,
//               controller: contentController,
//             ),
//
//             const SizedBox(height: 32),
//
//             CustomBottom(onTap: saveNote),
//
//             const SizedBox(height: 32),
//           ],
//         ),
//       ),
//     );
//   }
// }
//



import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import '../../app_database.dart';
import '../../node_class.dart';
import 'custom_bottom.dart';
import 'custom_text_field.dart';

//  Controller للـ AddNoteBottomSheet
class AddNoteController extends GetxController {
  var useLocation = false.obs; // reactive checkbox
  final titleController = TextEditingController();
  final contentController = TextEditingController();

  // دالة للحصول على الموقع لو لازم
  Future<Position?> getLocationIfNeeded() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      Get.snackbar('Error', 'Location services are disabled');
      return null;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return null;
    }

    if (permission == LocationPermission.deniedForever) {
      Get.snackbar('Error', 'Location permission permanently denied');
      return null;
    }

    return await Geolocator.getCurrentPosition();
  }

  // دالة الحفظ
  Future<void> saveNote(BuildContext context) async {
    if (titleController.text.isEmpty || contentController.text.isEmpty) return;

    final db = await NoteDatabase.getInstance();

    // 1️⃣ حفظ النوت فورًا بدون اللوكيشن
    final note = NoteModel(
      title: titleController.text,
      content: contentController.text,
      date: DateTime.now().toString(),
      latitude: null,
      longitude: null,
    );

    final noteId = await db.noteDao.insertNote(note); // حفظ وإرجاع ID

    // مسح القيم بعد الحفظ
    titleController.clear();
    contentController.clear();
    Navigator.pop(context);

    // 2️⃣ لو checkbox مفعلة → جلب اللوكيشن في الخلفية وتحديث النوت
    if (useLocation.value) {
      getLocationIfNeeded().then((pos) async {
        if (pos != null && noteId != 0) {
          await db.noteDao.updateNoteLocation(
            noteId,
            pos.latitude,
            pos.longitude,
          );
        }
      }).catchError((e) {
        print('Error getting location in background: $e');
      });
    }

    // مسح checkbox بعد العملية
    useLocation.value = false;
  }

  @override
  void onClose() {
    titleController.dispose();
    contentController.dispose();
    super.onClose();
  }
}

// 🔹 BottomSheet
class AddNoteBottomSheet extends StatelessWidget {
  AddNoteBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AddNoteController(), tag: UniqueKey().toString());

    return Padding(
      padding: MediaQuery.of(context).viewInsets.add(const EdgeInsets.all(16)),
      child: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 32),

            // عنوان النوت
            CustomTextField(
              hint: 'Note Title',
              controller: controller.titleController,
            ),

            const SizedBox(height: 16),

            // Checkbox لاستخدام الموقع
            Row(
              children: [
                Obx(() => Checkbox(
                  value: controller.useLocation.value,
                  onChanged: (val) => controller.useLocation.value = val ?? false,
                )),
                const Text('Use location', style: TextStyle(fontSize: 16)),
              ],
            ),

            const SizedBox(height: 16),

            // محتوى النوت
            CustomTextField(
              hint: 'Content',
              maxLines: 5,
              controller: controller.contentController,
            ),

            const SizedBox(height: 32),
            CustomBottom(onTap: () => controller.saveNote(context)),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
