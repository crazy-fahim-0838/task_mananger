import 'package:flutter/material.dart';
import 'package:task_manager/data/model/task_count_model.dart';
import 'package:task_manager/data/model/task_model.dart';
import 'package:task_manager/data/services/api_caller.dart';
import 'package:task_manager/data/utils/urls.dart';
import 'package:task_manager/ui/widget/centered_progress.dart';
import 'package:task_manager/ui/widget/snack_message.dart';
import 'package:task_manager/ui/widget/task_count_card.dart';

import '../../widget/task_card.dart';

class NewTaskScreens extends StatefulWidget {
  const NewTaskScreens({super.key});

  @override
  State<NewTaskScreens> createState() => _NewTaskScreensState();
}

class _NewTaskScreensState extends State<NewTaskScreens> {
  List<TaskCountModel> taskCountList = [];
  List<TaskModel> taskList = [];

  bool taskCountInProgress = false;
  bool getTaskInProgress = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _taskCount();
    _getTask();
  }

  Future<void> _taskCount() async {
    taskCountInProgress = true;
    setState(() {});

    final ApiResponse response = await ApiCaller.getRequest(
      url: Urls.taskStatusCountUrl,
    );

    if (response.isSuccessful) {
      List<TaskCountModel> list = [];

      for (Map<String, dynamic> jsonData in response.responseData['data']) {
        list.add(TaskCountModel.fromJson(jsonData));
      }
      taskCountList = list;
    } else {
      showSnack(context, response.errorMessage);
    }
    taskCountInProgress = false;
    setState(() {});
  }

  Future<void> _getTask() async {
    getTaskInProgress = true;
    setState(() {});

    final ApiResponse response = await ApiCaller.getRequest(
      url: Urls.taskStatusUrl("New"),
    );

    if (response.isSuccessful) {
      List<TaskModel> list = [];

      for (Map<String, dynamic> jsonData in response.responseData['data']) {
        list.add(TaskModel.fromJson(jsonData));
      }
      taskList = list;
    } else {
      showSnack(context, response.errorMessage);
    }

    getTaskInProgress = false;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          SizedBox(height: 20),
          SizedBox(
            height: 80,
            child: taskCountList.isEmpty
                ? const Center(
              child: Text(
                "কোনো ডাটা পাওয়া যায়নি",
                style: TextStyle(color: Colors.grey, fontSize: 13),
              ),
            ) :Visibility(
              visible: taskCountInProgress == false,
              replacement: CenteredProgress(),
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 10),
                scrollDirection: Axis.horizontal,
                itemCount: taskCountList.length,
                itemBuilder: (context, index) {
                  return TaskCountCard(
                    taskType: taskCountList[index].status,
                    taskCount: taskCountList[index].count,
                  );
                },
                separatorBuilder: (context, index) {
                  return SizedBox(width: 5);
                },
              ),
            ),
          ),
          SizedBox(height: 10),

          Expanded(
            child: taskList.isEmpty
                ? const Center(
              child: Text(
                "কোনো ডাটা পাওয়া যায়নি",
                style: TextStyle(color: Colors.grey, fontSize: 13),
              ),
            )
                :Visibility(
              visible: getTaskInProgress == false,
              replacement: CenteredProgress(),
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 10),
                scrollDirection: Axis.vertical,
                itemBuilder: (context, index) {
                  return TaskCard(
                    taskModel: taskList[index],
                    refresh: () {
                      _getTask();
                      _taskCount();
                    },
                    color: Colors.blue,
                  );
                },
                separatorBuilder: (context, index) {
                  return SizedBox(height: 5);
                },
                itemCount: taskList.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
