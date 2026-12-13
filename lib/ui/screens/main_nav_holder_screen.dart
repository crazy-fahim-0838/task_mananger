import 'package:flutter/material.dart';
import 'package:task_manager/ui/screens/create_new_task.dart';
import 'package:task_manager/ui/screens/nav_screens/cancel_task_screens.dart';
import 'package:task_manager/ui/screens/nav_screens/complete_task_screens.dart';
import 'package:task_manager/ui/screens/nav_screens/new_task_screens.dart';
import 'package:task_manager/ui/screens/nav_screens/progress_task_screens.dart';

import '../widget/buildAppBar.dart';

class MainNavHolderScreen extends StatefulWidget {
  const MainNavHolderScreen({super.key});

  static const String name = "/MainDashBoard";

  @override
  State<MainNavHolderScreen> createState() => _MainNavHolderScreenState();
}

class _MainNavHolderScreenState extends State<MainNavHolderScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    NewTaskScreens(),
    ProgressTaskScreens(),
    CancelTaskScreens(),
    CompleteTaskScreens(),
  ];

  _moveToNext() {
    Navigator.pushNamed(context, CreateNewTask.name);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: _moveToNext,
        backgroundColor: Colors.green,
        child: Icon(Icons.add, color: Colors.white,),
      ),

      body: _screens[_selectedIndex],
      appBar: buildAppBar(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          _selectedIndex = index;
          setState(() {});
        },
        destinations: [
          NavigationDestination(icon: Icon(Icons.new_label), label: "New"),
          NavigationDestination(
            icon: Icon(Icons.restart_alt),
            label: "Progress",
          ),
          NavigationDestination(
            icon: Icon(Icons.cancel_outlined),
            label: "Cancel",
          ),
          NavigationDestination(
            icon: Icon(Icons.done_outline_rounded),
            label: "Complete",
          ),
        ],
      ),
    );
  }
}
