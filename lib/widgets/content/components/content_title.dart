import 'package:flutter/material.dart';

class TitleContainer extends StatelessWidget {
  const TitleContainer({required this.titleController, super.key});
  final TextEditingController titleController;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 55),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: const Color.fromARGB(255, 245, 245, 245),
      ),
      child: TextField(
        controller: titleController,
        textAlign: TextAlign.center,
        decoration: const InputDecoration(
          border: InputBorder.none,
          hintText: 'Title',
        ),
        textAlignVertical: TextAlignVertical.center,
        expands: true,
        minLines: null,
        maxLines: null,
      ),
    );
  }
}
