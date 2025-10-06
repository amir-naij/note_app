import 'package:flutter/material.dart';
import 'package:note_app_new/widgets/content/components/content_text.dart';
import 'package:note_app_new/widgets/content/components/content_title.dart';

class ContentPage extends StatefulWidget {
  const ContentPage({
    required this.saveNote,
    required this.removeNote,
    required this.isNew,
    this.text,
    this.title,
    this.index,
    this.changeTitle,
    super.key,
  });
  final Function saveNote;
  final Function removeNote;
  final bool isNew;
  final String? title;
  final String? text;
  final int? index;
  final Function? changeTitle;

  @override
  State<ContentPage> createState() => _ContentPageState();
}

class _ContentPageState extends State<ContentPage> {
  var textController = TextEditingController();
  var titleController = TextEditingController();

  @override
  void initState() {
    if (widget.text != null) {
      textController.text = widget.text!;
    }
    if (widget.title != null) {
      titleController.text = widget.title!;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onBackPressed,
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          leading: BackButton(
            onPressed: onSaveNote,
            style: ButtonStyle().copyWith(
              iconSize: const MaterialStatePropertyAll(25),
            ),
          ),
          actions: [
            IconButton(
              visualDensity: const VisualDensity(horizontal: 2, vertical: 2),
              tooltip: 'Save',
              iconSize: 25,
              onPressed: onSaveNote,
              icon: const Icon(Icons.check_sharp),
            ),
          ],
        ),
        body: SingleChildScrollView(
          physics: ClampingScrollPhysics(),
          child: SizedBox(
            height: MediaQuery.of(context).size.height,
            child: Column(
              children: [
                Expanded(
                  child: TitleContainer(titleController: titleController),
                ),
                Expanded(
                  child: TextContainer(textController: textController),
                  flex: 10,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void onSaveNote() {
    final contentText = textController.text;
    final contentTitle = titleController.text;
    if (contentTitle.isNotEmpty || contentText.isNotEmpty) {
      if (widget.isNew) {
        widget.saveNote(contentTitle, contentText);
      } else {
        widget.saveNote(
          contentTitle,
          contentText,
          widget.index,
          widget.changeTitle,
        );
      }
    } else if (!widget.isNew) {
      widget.removeNote(widget.index);
    }
    Navigator.of(context).pop();
  }

  Future<bool> _onBackPressed() async {
    onSaveNote();
    return true;
  }
}
