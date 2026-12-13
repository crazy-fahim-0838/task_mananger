import 'package:flutter/material.dart';

import '../../../data/model/task_model.dart';
import '../../../data/services/api_caller.dart';
import '../../../data/utils/urls.dart';
import '../../widget/centered_progress.dart';
import '../../widget/snack_message.dart';
import '../../widget/task_card.dart';

class CompleteTaskScreens extends StatefulWidget {
  const CompleteTaskScreens({super.key});

  @override
  State<CompleteTaskScreens> createState() => _CompleteTaskScreensState();
}

class _CompleteTaskScreensState extends State<CompleteTaskScreens> {

  List<TaskModel> taskList = [];

  bool getTaskInProgress = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _getTask();
  }

  Future<void> _getTask()async{
    getTaskInProgress = true;
    setState(() {});

    final ApiResponse response = await ApiCaller.getRequest(url: Urls.taskStatusUrl("Completed"));


    if(response.isSuccessful){
      List<TaskModel> list = [];

      for(Map<String, dynamic> jsonData in response.responseData['data']){
        list.add(TaskModel.fromJson(jsonData));
      }
      taskList = list;
    }else{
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
                  return TaskCard(taskModel: taskList[index], refresh: (){
                    _getTask();
                  }, color: Colors.green);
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
