// import 'package:flutter/material.dart';
// import 'custom_app_bar.dart';
// import 'note_list_view.dart';
//
// class NotesViewBody extends StatelessWidget {
//   const NotesViewBody({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding:  EdgeInsets.symmetric(horizontal: 24),
//       child: Column(
//         children: [
//           SizedBox(
//             height: 70,
//           ),
//           CustomAppBar(
//             title: 'Notes',
//             icon: Icons.search,
//           ),
//           Expanded(child: NoteListView()),
//         ],
//       ),
//     );
//   }
// }
//
//




import 'package:flutter/material.dart';
import 'custom_app_bar.dart';
import 'note_list_view.dart';

class NotesViewBody extends StatelessWidget {
  const NotesViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          const SizedBox(height: 70),
          const CustomAppBar(
            title: 'Notes',
            icon: Icons.search,
          ),
          Expanded(child: NoteListView()),
        ],
      ),
    );
  }
}
