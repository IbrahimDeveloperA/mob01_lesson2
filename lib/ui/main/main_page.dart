import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:mob01_lesson2/data/models/note_model.dart';
import 'package:mob01_lesson2/router/app_router.gr.dart';
import 'package:mob01_lesson2/ui/main/widgets/note_list_widget.dart'
    show NoteListWidget;

@RoutePage()
class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final List<NoteModel> notes = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Main')),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final NoteModel? noteModel = await context.router.push(
            CreateTodoRoute(),
          );
          if (noteModel != null) {
            notes.add(noteModel);
            setState(() {});
          }
          print(notes.length);
        },
        child: Icon(Icons.add),
      ),
      body: ListView.separated(
        itemCount: notes.length,
        padding: EdgeInsets.symmetric(horizontal: 20),
        separatorBuilder: (context, index) => Divider(),
        itemBuilder: (context, index) {
          return NoteListWidget(
            noteModel: notes[index],
            onLongPress: () {
              deleteDialog(
                positiveClick: () {
                  notes.remove(notes[index]);
                  setState(() {});
                  context.pop();
                },
              );
            },
          );
        },
      ),
    );
  }

  void deleteDialog({required VoidCallback positiveClick}) {
    showDialog<String>(
      context: context,
      builder: (BuildContext context) => Dialog(
        child: Padding(
          padding: const .all(8.0),
          child: Column(
            mainAxisSize: .min,
            mainAxisAlignment: .center,
            children: <Widget>[
              const Text('Are you sure?', style: TextStyle(fontSize: 20)),
              const SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {
                      context.pop();
                    },
                    child: const Text('No'),
                  ),
                  TextButton(
                    onPressed: () {
                      positiveClick();
                    },
                    child: const Text(
                      'Yes',
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
