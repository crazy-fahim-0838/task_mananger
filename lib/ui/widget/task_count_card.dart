import 'package:flutter/material.dart';

class TaskCountCard extends StatelessWidget {
  const TaskCountCard({
    super.key, required this.taskType, required this.taskCount,
  });

  final String taskType;
  final int taskCount;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 5),
        child: Column(
          children: [
            Text(taskCount.toString(), style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.black,),),
            Text(taskType, style: Theme.of(context).textTheme.titleSmall?.copyWith(color: Colors.grey,),)
          ],
        ),
      ),
    );
  }
}