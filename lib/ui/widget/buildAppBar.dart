import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:task_manager/ui/controller/auth_controller.dart';
import 'package:task_manager/ui/screens/login_screen.dart';
import 'package:task_manager/ui/screens/update_profile.dart';

class buildAppBar extends StatefulWidget implements PreferredSizeWidget {
  const buildAppBar({
    super.key, this.isFromUpdateProfile,
  });


  final bool? isFromUpdateProfile;
  @override
  State<buildAppBar> createState() => _buildAppBarState();


  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);

}

class _buildAppBarState extends State<buildAppBar>{
  @override
  Widget build(BuildContext context) {
    final profileImage = AuthController.userModel!.photo;
    final b64 = profileImage.substring(profileImage.indexOf(',') + 1);
    
    ImageProvider? imageProvider;
    
    imageProvider = MemoryImage(base64Decode(b64));
    return AppBar(
      backgroundColor: Colors.green,
      title: GestureDetector(
        onTap: ()=> _onTapNext(widget.isFromUpdateProfile),
        child: Row(
          spacing: 5,
          children: [
            CircleAvatar(
              radius: 20,
              backgroundImage: imageProvider,
              child: profileImage.isEmpty ? Icon(Icons.person) : null,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(AuthController.userModel!.fullName,
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 17),
                ),
                Text(AuthController.userModel!.email,
                  style: TextStyle(color: Colors.white, fontSize: 10),
                ),
              ],
            )
          ],
        ),
      ),
      actions: [
        IconButton(onPressed: logOut, icon: Icon(Icons.logout, color: Colors.white,))
      ],
    );
  }

  Future<void> logOut()async{
    await AuthController.clearUserData();
    Navigator.pushNamedAndRemoveUntil(context, LoginScreen.name, (predicate)=>false);

  }

  _onTapNext(bool? fromUpdateProfile){

    if(fromUpdateProfile ?? false) return;
    else Navigator.pushNamed(context, UpdateProfile.name);

  }


}
