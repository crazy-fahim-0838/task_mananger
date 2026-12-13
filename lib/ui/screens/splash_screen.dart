import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:logger/logger.dart';
import 'package:task_manager/ui/controller/auth_controller.dart';
import 'package:task_manager/ui/screens/login_screen.dart';
import 'package:task_manager/ui/screens/main_nav_holder_screen.dart';
import 'package:task_manager/ui/utils/image_path.dart';
import 'package:task_manager/ui/widget/background_image.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  static const name = "/";

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _moveToNextScreen();
  }

  Future<void> _moveToNextScreen() async {
    await Future.delayed(Duration(seconds: 3));

    final bool isLogged = await AuthController.isUserLoggedIn();
    if(isLogged){
      await AuthController.getUserData();
      Navigator.pushReplacementNamed(context, MainNavHolderScreen.name);
    }else{
      Navigator.pushReplacementNamed(context, LoginScreen.name);
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BackgroundImage(
        child: Center(child: SvgPicture.asset(ImagePath.logoImagePath)),
      ),
    );
  }
}
