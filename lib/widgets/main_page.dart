import 'package:flutter/material.dart';
import 'package:note_app_new/widgets/content/content_page.dart';
import 'package:note_app_new/widgets/notes/note_item.dart';
import 'package:note_app_new/widgets/notes/notes_list.dart';
import 'package:shared_preferences/shared_preferences.dart';

final List<NoteItem> notesList = [];
List<String> titlesList = [];
List<String> textsList = [];

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() {
    return MainPageState();
  }
}

class MainPageState extends State<MainPage> {
  @override
  void initState() {
    setUpHomePage();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notes')),
      body: notesList.isEmpty
          ? emptyListText
          : NotesList(notesList).notesListView,
      floatingActionButton: FloatingActionButton(
        onPressed: () => openContentPage(saveNote: addNote, isNew: true),
        shape: const OvalBorder(),
        tooltip: 'Add Note',
        child: const Icon(Icons.add),
      ),
    );
  }

  var emptyListText = Center(
    child: Text(
      'There is no note to show!',
      style: const TextStyle().copyWith(fontSize: 16),
    ),
  );

  void openContentPage({
    required Function saveNote,
    required isNew,
    String? title,
    String? text,
    int? index,
    Function? changeTitle,
  }) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ContentPage(
          saveNote: saveNote,
          removeNote: removeNote,
          isNew: isNew,
          title: title,
          text: text,
          index: index,
          changeTitle: changeTitle,
        ),
      ),
    );
  }

  void addNote(String title, String text) async {
    setState(() {
      notesList.add(
        NoteItem(
          title: title,
          text: text,
          index: notesList.length,
          onRemoveNote: showRemoveMessage,
          onOpenContentPage: openContentPage,
          saveNote: editNote,
        ),
      );
    });
    titlesList.add(title);
    textsList.add(text);
    final prefs = await SharedPreferences.getInstance();
    prefs.setStringList('titles_list', titlesList);
    prefs.setStringList('texts_list', textsList);
  }

  void editNote(
    String title,
    String text,
    int index,
    Function changeTitle,
  ) async {
    notesList[index].text = text;
    changeTitle(title);
    titlesList[index] = title;
    textsList[index] = text;
    final prefs = await SharedPreferences.getInstance();
    prefs.setStringList('titles_list', titlesList);
    prefs.setStringList('texts_list', textsList);
  }

  void setUpHomePage() async {
    final prefs = await SharedPreferences.getInstance();
    titlesList = prefs.getStringList('titles_list')!;
    textsList = prefs.getStringList('texts_list')!;
    for (int i = 0; i < titlesList.length; i++) {
      setState(() {
        notesList.add(
          NoteItem(
            title: titlesList[i],
            text: textsList[i],
            index: i,
            onRemoveNote: showRemoveMessage,
            onOpenContentPage: openContentPage,
            saveNote: editNote,
          ),
        );
      });
    }
  }

  void removeNote(int index) async {
    final noteItem = notesList[index];
    final title = titlesList[index];
    final text = textsList[index];
    setState(() {
      notesList.removeAt(index);
    });
    titlesList.removeAt(index);
    textsList.removeAt(index);
    final prefs = await SharedPreferences.getInstance();
    prefs.setStringList('titles_list', titlesList);
    prefs.setStringList('texts_list', textsList);

    for (int i = index; i < notesList.length; i++) {
      notesList[i].index--;
    }

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Note removed successfully.'),
        duration: const Duration(seconds: 3),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () => insertNote(
            noteItem: noteItem,
            index: index,
            title: title,
            text: text,
          ),
        ),
      ),
    );
  }

  void showRemoveMessage(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Warning!'),
        content: const Text('Are you sure you want to remove this note?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('No'),
          ),
          ElevatedButton(
            onPressed: () {
              removeNote(index);
              Navigator.pop(context);
            },
            child: const Text('Yes'),
          ),
        ],
      ),
    );
  }

  void insertNote({
    required NoteItem noteItem,
    required int index,
    required String title,
    required String text,
  }) async {
    setState(() {
      notesList.insert(index, noteItem);
    });
    titlesList.insert(index, title);
    textsList.insert(index, text);
    final prefs = await SharedPreferences.getInstance();
    prefs.setStringList('titles_list', titlesList);
    prefs.setStringList('texts_list', textsList);
    for (int i = index + 1; i < notesList.length; i++) {
      notesList[i].index++;
    }
  }
}
