import 'package:flutter/material.dart';
import 'package:mob01_lesson2/data/models/note_model.dart';

class NoteListWidget extends StatelessWidget {
  const NoteListWidget({
    super.key,
    required this.noteModel,
    required this.onLongPress,
  });

  final NoteModel noteModel;
  final VoidCallback onLongPress;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onLongPress: onLongPress,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            noteModel.title,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
          ),
          Text(noteModel.desc, style: TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
