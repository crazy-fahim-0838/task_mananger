import 'package:flutter/material.dart';
import 'package:task_manager/data/model/task_model.dart';
import 'package:task_manager/data/services/api_caller.dart';
import 'package:task_manager/data/utils/urls.dart';
import 'package:task_manager/ui/widget/snack_message.dart';

class TaskCard extends StatefulWidget {
  const TaskCard({
    super.key, required this.taskModel, required this.refresh, required this.color
  });

  @override
  State<TaskCard> createState() => _TaskCardState();


  final TaskModel taskModel;
  final Color color;
  final VoidCallback refresh;
}

class _TaskCardState extends State<TaskCard> {
  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: ListTile(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.taskModel.title,
              style: Theme
                  .of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            Text(
              widget.taskModel.description,
              style: Theme
                  .of(
                context,
              )
                  .textTheme
                  .titleSmall
                  ?.copyWith(color: Colors.grey),
            ),
            SizedBox(height: 10),
            Text(
              widget.taskModel.createdDate,
              style: Theme
                  .of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),

            Row(
              children: [
                Chip(label: Text(
                  widget.taskModel.status, style: TextStyle(color: Colors.white),),
                  backgroundColor: widget.color,),
                Spacer(),
                IconButton(onPressed: _showDialoge, icon: Icon(Icons.edit)),
                IconButton(onPressed: _deleteTask, icon: Icon(Icons.delete)),
              ],
            )
          ],
        ),
      ),
    );
  }

  _showDialoge() {
    showDialog(context: context, builder: (ctx){
      return AlertDialog(
        title: Text('Change Text'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              onTap: ()=> _updateTask('New'),
              title: Text("New"),
              trailing: widget.taskModel.status == "New" ? Icon(Icons.done) : null,
            ),
            ListTile(
              onTap: ()=> _updateTask('Progress'),
              title: Text("Progress"),
              trailing: widget.taskModel.status == "Progress" ? Icon(Icons.done) : null,
            ),
            ListTile(
              onTap: ()=> _updateTask('Cancel'),
              title: Text("Cancel"),
              trailing: widget.taskModel.status == "Cancel" ? Icon(Icons.done) : null,
            ),
            ListTile(
              onTap: ()=> _updateTask('Completed'),
              title: Text("Completed"),
              trailing: widget.taskModel.status == "Completed" ? Icon(Icons.done) : null,
            )
          ],
        ),

      );
    });
  }


  Future<void> _updateTask(String status) async {
    if(status == widget.taskModel.status) return;

    Navigator.pop(context);
    final ApiResponse response = await ApiCaller.getRequest(
        url: Urls.statusUpdateUrl(widget.taskModel.id, status));
    if (response.isSuccessful) {
      widget.refresh();
    } else {
      showSnack(context, response.errorMessage);
    }
  }


  Future<void> _deleteTask() async {

    final ApiResponse response = await ApiCaller.getRequest(
        url: Urls.deleteTaskUrl(widget.taskModel.id));
    if (response.isSuccessful) {
      widget.refresh();
    } else {
      showSnack(context, response.errorMessage);
    }
  }



}