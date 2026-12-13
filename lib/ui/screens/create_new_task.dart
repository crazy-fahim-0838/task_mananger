import 'package:flutter/material.dart';
import 'package:task_manager/data/services/api_caller.dart';
import 'package:task_manager/data/utils/urls.dart';
import 'package:task_manager/ui/screens/main_nav_holder_screen.dart';
import 'package:task_manager/ui/widget/background_image.dart';
import 'package:task_manager/ui/widget/buildAppBar.dart';
import 'package:task_manager/ui/widget/snack_message.dart';

import '../widget/centered_progress.dart';

class CreateNewTask extends StatefulWidget {
  const CreateNewTask({super.key});

  static const name = "/CreateNewTask";

  @override
  State<CreateNewTask> createState() => _CreateNewTaskState();
}

class _CreateNewTaskState extends State<CreateNewTask> {
  final TextEditingController _titleTEC = TextEditingController();
  final TextEditingController _desTEC = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool newTaskInProgress = false;

  _onTapAddTaskBtn() {
    if (_formKey.currentState!.validate()) _addTask();
  }

  Future<void> _addTask() async {
    newTaskInProgress = true;
    setState(() {});

    Map<String, dynamic> taskData = {
      "title": _titleTEC.text.trim(),
      "description": _desTEC.text.trim(),
      "status": "New",
    };
    
    final ApiResponse response = await ApiCaller.postRequest(url: Urls.createTaskUrl, body: taskData);

    if(response.isSuccessful){
      _clearData();
      showSnack(context, "Task Added Successfully");
      Navigator.pushNamedAndRemoveUntil(context, MainNavHolderScreen.name, (predicate) => false);
    }else{
      showSnack(context, response.errorMessage);
    }

    newTaskInProgress = false;
    setState(() {});

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(),
      body: BackgroundImage(
        child: SingleChildScrollView(
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: Form(
                key: _formKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 80),
                    Text(
                      "Add New Task",
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    SizedBox(height: 24),
                    TextFormField(
                      controller: _titleTEC,
                      textInputAction: TextInputAction.next,
                      validator: (value) {
                        if (value?.trim().isEmpty ?? false) {
                          return "Enter Title";
                        }
                        return null;
                      },
                      decoration: InputDecoration(hintText: "Title"),
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      controller: _desTEC,
                      minLines: 5,
                      maxLines: 10,
                      validator: (value) {
                        if (value?.trim().isEmpty ?? false) {
                          return "Enter Description";
                        }
                        return null;
                      },
                      decoration: InputDecoration(hintText: "Description"),
                    ),

                    SizedBox(height: 10),
                    Visibility(
                      visible: newTaskInProgress == false,
                      replacement: CenteredProgress(),
                      child: FilledButton(
                        onPressed: _onTapAddTaskBtn,
                        child: Text("Add Task"),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  _clearData(){
    _titleTEC.clear();
    _desTEC.clear();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _titleTEC.dispose();
    _desTEC.dispose();
  }
}
