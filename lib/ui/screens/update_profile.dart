import 'dart:convert';

import 'package:email_validator/email_validator.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:task_manager/data/model/user_model.dart';
import 'package:task_manager/data/services/api_caller.dart';
import 'package:task_manager/data/utils/urls.dart';
import 'package:task_manager/ui/controller/auth_controller.dart';
import 'package:task_manager/ui/screens/main_nav_holder_screen.dart';
import 'package:task_manager/ui/widget/buildAppBar.dart';
import 'package:task_manager/ui/widget/centered_progress.dart';
import 'package:task_manager/ui/widget/pic_picker_field.dart';
import 'package:task_manager/ui/widget/snack_message.dart';

import '../widget/background_image.dart';

class UpdateProfile extends StatefulWidget {
  const UpdateProfile({super.key});

  static const name = "/UpdateProfile";

  @override
  State<UpdateProfile> createState() => _UpdateProfileState();
}

class _UpdateProfileState extends State<UpdateProfile> {
  final TextEditingController _emailTEC = TextEditingController();
  final TextEditingController _firstNameTEC = TextEditingController();
  final TextEditingController _lastNameTEC = TextEditingController();
  final TextEditingController _mobileTEC = TextEditingController();
  final TextEditingController _passwordTEC = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final ImagePicker _imagePicker = ImagePicker();
  XFile? _mPhoto;

  bool updateUserDataInProgress = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _getUserData();
  }

  Future<void> _imagePick() async {
    XFile? _pickedImage = await _imagePicker.pickImage(
      source: ImageSource.gallery,
    );
    if (_pickedImage != null) {
      _mPhoto = _pickedImage;
      setState(() {});
    }
  }

  _getUserData() {
    UserModel userData = AuthController.userModel!;

    _emailTEC.text = userData.email;
    _firstNameTEC.text = userData.firstName;
    _lastNameTEC.text = userData.lastName;
    _mobileTEC.text = userData.mobile;
  }

  _moveToNext() {
    if (_formKey.currentState!.validate()) _updateUserData();
  }

  Future<void> _updateUserData() async {
    updateUserDataInProgress = true;
    setState(() {});

    Map<String, dynamic> jsonBody = {
      "email": _emailTEC.text.trim(),
      "firstName": _firstNameTEC.text.trim(),
      "lastName": _lastNameTEC.text.trim(),
      "mobile": _mobileTEC.text.trim(),
    };

    if (_passwordTEC.text.isNotEmpty) {
      jsonBody["password"] = _passwordTEC.text;
    }
    final bytes;
    final mime;
    bytes = await _mPhoto!.readAsBytes();
    mime = _mPhoto!.mimeType ?? 'image/jpeg';
    if (_mPhoto != null) {
      jsonBody["photo"] = "data:$mime;base64,${base64Encode(bytes)}";
    }

    final ApiResponse response = await ApiCaller.postRequest(
      url: Urls.profileUpdateUrl,
      body: jsonBody,
    );

    if (response.isSuccessful) {
      _passwordTEC.clear();

      UserModel model = UserModel(
        email: _emailTEC.text.trim(),
        firstName: _firstNameTEC.text.trim(),
        lastName: _lastNameTEC.text.trim(),
        mobile: _mobileTEC.text.trim(),
        photo: "data:$mime;base64,${base64Encode(bytes)}" ?? AuthController.userModel!.photo,
      );
      await AuthController.updateUserData(model);

      showSnack(context, "Profile Update Successfully");
      Navigator.pushNamedAndRemoveUntil(
        context,
        MainNavHolderScreen.name,
        (predicate) => false,
      );
    } else {
      showSnack(context, response.errorMessage);
    }

    updateUserDataInProgress = false;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(isFromUpdateProfile: true),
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
                      "Update Profile",
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    SizedBox(height: 24),
                    PicPickerField(
                      onTapPickImage: _imagePick,
                      pickedImage: _mPhoto,
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      controller: _emailTEC,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      validator: (value) {
                        String inputText = value ?? '';
                        if (EmailValidator.validate(inputText) == false) {
                          return "Enter Valid Email Address";
                        }
                        return null;
                      },
                      enabled: false,
                      decoration: InputDecoration(hintText: "Email"),
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      controller: _firstNameTEC,
                      textInputAction: TextInputAction.next,
                      validator: (value) {
                        if (value?.trim().isEmpty ?? false) {
                          return "Enter Valid First Name";
                        }
                        return null;
                      },
                      decoration: InputDecoration(hintText: "First Name"),
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      controller: _lastNameTEC,
                      textInputAction: TextInputAction.next,
                      validator: (value) {
                        if (value?.trim().isEmpty ?? false) {
                          return "Enter Valid Last Name";
                        }
                        return null;
                      },
                      decoration: InputDecoration(hintText: "Last Name"),
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      controller: _mobileTEC,
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.phone,
                      validator: (value) {
                        if (value?.trim().length != 11) {
                          return "Enter Valid Mobile Number";
                        }
                        return null;
                      },
                      decoration: InputDecoration(hintText: "Mobile Number"),
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      controller: _passwordTEC,
                      obscureText: true,
                      validator: (value) {
                        if ((value != null && value.isNotEmpty) &&
                            value.length < 6) {
                          return "Enter 6 digit valid Password";
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        hintText: "Password(Optional)",
                      ),
                    ),
                    SizedBox(height: 10),
                    Visibility(
                      visible: updateUserDataInProgress == false,
                      replacement: CenteredProgress(),
                      child: FilledButton(
                        onPressed: _moveToNext,
                        child: Text("Update Profile"),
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

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _emailTEC.dispose();
    _firstNameTEC.dispose();
    _lastNameTEC.dispose();
    _mobileTEC.dispose();
    _passwordTEC.dispose();
  }
}
