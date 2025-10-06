import 'package:flutter/material.dart';

// ignore: must_be_immutable
class NoteItem extends StatefulWidget {
  NoteItem({
    super.key,
    required this.title,
    required this.index,
    required this.onRemoveNote,
    required this.onOpenContentPage,
    required this.text,
    required this.saveNote,
  });

  String title;
  int index;
  String text;
  final Function onRemoveNote;
  final Function onOpenContentPage;
  final Function saveNote;
  @override
  State<NoteItem> createState() {
    return NoteItemState();
  }
}

class NoteItemState extends State<NoteItem> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => widget.onOpenContentPage(
        title: widget.title,
        text: widget.text,
        index: widget.index,
        isNew: false,
        saveNote: widget.saveNote,
        changeTitle: changeTitle,
      ),
      child: Card(
        surfaceTintColor: Colors.transparent,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(widget.title),
              IconButton(
                onPressed: () => widget.onRemoveNote(widget.index),
                icon: const Icon(Icons.delete),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void changeTitle(String title) {
    setState(() {
      widget.title = title;
    });
  }
}
