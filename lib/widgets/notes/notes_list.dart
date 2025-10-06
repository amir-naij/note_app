import 'package:flutter/material.dart';
import 'package:note_app_new/widgets/notes/note_item.dart';

class NotesList {
  const NotesList(this.notes);
  final List<NoteItem> notes;
  ListView get notesListView {
    return ListView.builder(
      itemBuilder: (context, index) => notes[index],
      itemCount: notes.length,
    );
  }
}
