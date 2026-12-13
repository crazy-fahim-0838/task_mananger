import 'package:flutter/material.dart';
import 'package:task_manager/ui/screens/create_new_task.dart';
import 'package:task_manager/ui/screens/forgot_pass_email_screen.dart';
import 'package:task_manager/ui/screens/forgot_pass_new_pass_screen.dart';
import 'package:task_manager/ui/screens/forgot_pass_otp_screen.dart';
import 'package:task_manager/ui/screens/login_screen.dart';
import 'package:task_manager/ui/screens/main_nav_holder_screen.dart';
import 'package:task_manager/ui/screens/sign_up_screen.dart';
import 'package:task_manager/ui/screens/splash_screen.dart';
import 'package:task_manager/ui/screens/update_profile.dart';

class TaskManager extends StatelessWidget {
  const TaskManager({super.key});

  static GlobalKey<NavigatorState> navigatorS = GlobalKey<NavigatorState>();
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Task Manager",

      theme: ThemeData(
        colorSchemeSeed: Colors.green,
        textTheme: TextTheme(
          titleLarge: TextStyle(
            fontSize: 27,
            fontWeight: FontWeight.bold
          ),
          titleSmall: TextStyle(
            fontWeight: FontWeight.normal
          )
        ),

        inputDecorationTheme: InputDecorationTheme(
          contentPadding: EdgeInsets.symmetric(horizontal: 16),
          fillColor: Colors.white,
          filled: true,
          hintStyle: TextStyle(color: Colors.grey),
          border: OutlineInputBorder(
              borderSide: BorderSide.none
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide.none
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide.none
          ),
        ),

        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            fixedSize: Size.fromWidth(double.maxFinite),
            foregroundColor: Colors.white,
            backgroundColor: Colors.green,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            )
          )
        ),
      ),




      initialRoute: SplashScreen.name,

      routes: {
        SplashScreen.name: (_)=> SplashScreen(),
        LoginScreen.name: (_)=> LoginScreen(),
        SignUpScreen.name: (_)=> SignUpScreen(),
        ForgotPassEmailScreen.name: (_)=> ForgotPassEmailScreen(),
        ForgotPassOTPScreen.name: (_)=> ForgotPassOTPScreen(),
        ForgotPassNewPassScreen.name: (_)=> ForgotPassNewPassScreen(),
        MainNavHolderScreen.name: (_)=> MainNavHolderScreen(),
        UpdateProfile.name: (_)=> UpdateProfile(),
        CreateNewTask.name: (_)=> CreateNewTask(),
      },
    );
  }
}
