import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:task_manager/ui/utils/image_path.dart';

class BackgroundImage extends StatelessWidget {
  const BackgroundImage({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          SvgPicture.asset(ImagePath.bgImagePath, width: double.maxFinite, height: double.maxFinite, fit: BoxFit.cover,),
          child,
        ],
      ),
    );
  }
}
