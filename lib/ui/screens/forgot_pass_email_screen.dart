import 'dart:convert';

import 'package:email_validator/email_validator.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:task_manager/data/services/api_caller.dart';
import 'package:task_manager/data/utils/urls.dart';
import 'package:task_manager/ui/screens/forgot_pass_otp_screen.dart';
import 'package:task_manager/ui/screens/login_screen.dart';
import 'package:task_manager/ui/screens/sign_up_screen.dart';
import 'package:task_manager/ui/widget/background_image.dart';
import 'package:task_manager/ui/widget/centered_progress.dart';
import 'package:task_manager/ui/widget/snack_message.dart';

class ForgotPassEmailScreen extends StatefulWidget {
  const ForgotPassEmailScreen({super.key});

  static const name = "/ForgotPassEmail";

  @override
  State<ForgotPassEmailScreen> createState() => _ForgotPassEmailScreenState();
}

class _ForgotPassEmailScreenState extends State<ForgotPassEmailScreen> {
  final TextEditingController _emailTEC = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool recoveryEmailVerifyProgress = false;

  //==================================================================
  _moveToNext() {
    if (_formKey.currentState!.validate()) {
      _recoveryEmailVerify();
    }
  }

  Future<void> _recoveryEmailVerify() async {
    recoveryEmailVerifyProgress = true;
    setState(() {});

    final ApiResponse response = await ApiCaller.getRequest(
      url: Urls.recoveryEmailUrl(_emailTEC.text)
    );
    if (response.isSuccessful) {
      showSnack(context, 'Verify Email by Otp');
      Navigator.pushNamed(context, ForgotPassOTPScreen.name, arguments: _emailTEC.text);
    } else {
      showSnack(context, response.errorMessage);
    }

    recoveryEmailVerifyProgress = false;
    setState(() {});
  }

  _moveToLogin() {
    Navigator.pushNamedAndRemoveUntil(
      context,
      LoginScreen.name,
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BackgroundImage(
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
                    "Varify Email",
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  Text(
                    "A 6 digit Email will be send your Email Address",
                    style: Theme.of(
                      context,
                    ).textTheme.titleSmall?.copyWith(color: Colors.grey),
                  ),
                  SizedBox(height: 24),
                  TextFormField(
                    controller: _emailTEC,
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      String inputText = value ?? '';
                      if (EmailValidator.validate(inputText) == false) {
                        return "Enter Valid Email Address";
                      }
                      return null;
                    },
                    decoration: InputDecoration(hintText: "Email"),
                  ),
                  SizedBox(height: 10),
                  Visibility(
                    visible: recoveryEmailVerifyProgress == false,
                    replacement: CenteredProgress(),
                    child: FilledButton(
                      onPressed: _moveToNext,
                      child: Text("OTP"),
                    ),
                  ),
                  Center(
                    child: Column(
                      children: [
                        SizedBox(height: 25),
                        RichText(
                          text: TextSpan(
                            text: "Already have an Account? ",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                            children: [
                              TextSpan(
                                text: "Login",
                                style: TextStyle(color: Colors.green),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = _moveToLogin,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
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
  }
}
