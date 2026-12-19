import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:mob01_lesson2/data/models/note_model.dart';
import 'package:mob01_lesson2/ui/widgets/base_button.dart';

@RoutePage()
class CreateTodoPage extends StatelessWidget {
  CreateTodoPage({super.key});

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descController = TextEditingController();
  final ValueNotifier<bool> validate = ValueNotifier(false);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Create Todo')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _titleController,
              onChanged: (value) {
                if (_titleController.text.isNotEmpty &&
                    _descController.text.isNotEmpty) {
                  validate.value = true;
                } else {
                  validate.value = false;
                }
              },
              decoration: InputDecoration(hintText: "Title"),
            ),
            TextField(
              controller: _descController,
              onChanged: (value) {
                if (_titleController.text.isNotEmpty &&
                    _descController.text.isNotEmpty) {
                  validate.value = true;
                } else {
                  validate.value = false;
                }
              },
              decoration: InputDecoration(hintText: "Description"),
            ),
            const SizedBox(height: 20),
            ValueListenableBuilder(
              valueListenable: validate,
              builder: (context, value, child) {
                print("validate");
                return BaseButton(
                  title: "Create",
                  enable: validate.value,
                  onTap: () {
                    if (_titleController.text.isNotEmpty &&
                        _descController.text.isNotEmpty) {
                      final NoteModel todoModel = NoteModel(
                        title: _titleController.text,
                        desc: _descController.text,
                      );
                      context.pop(todoModel);
                    }
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
