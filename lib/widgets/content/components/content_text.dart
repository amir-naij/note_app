import 'package:flutter/material.dart';

class TextContainer extends StatelessWidget {
  const TextContainer({required this.textController, super.key});
  final TextEditingController textController;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: const Color.fromARGB(255, 245, 245, 245),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      //color: Color.fromARGB(255, 245, 245, 245),
      margin: const EdgeInsets.symmetric(horizontal: 35, vertical: 10),
      height: double.infinity,
      child: TextField(
        maxLines: null,
        minLines: null,
        expands: true,
        showCursor: true,
        decoration: const InputDecoration(
          border: InputBorder.none,
          hintText: 'type...',
        ),
        controller: textController,
      ),
    );
  }
}
