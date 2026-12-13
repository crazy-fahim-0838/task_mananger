import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:task_manager/ui/screens/forgot_pass_otp_screen.dart';
import 'package:task_manager/ui/screens/login_screen.dart';
import 'package:task_manager/ui/screens/sign_up_screen.dart';
import 'package:task_manager/ui/widget/background_image.dart';

class ForgotPassNewPassScreen extends StatefulWidget {
  const ForgotPassNewPassScreen({super.key});

  static const name = "/ForgotPassNewPass";

  @override
  State<ForgotPassNewPassScreen> createState() =>
      _ForgotPassNewPassScreenState();
}

class _ForgotPassNewPassScreenState extends State<ForgotPassNewPassScreen> {
  final TextEditingController _passTEC = TextEditingController();
  final TextEditingController _conPassTEC = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  //==================================================================
  _moveToNext() {
    Navigator.pushNamedAndRemoveUntil(
      context,
      LoginScreen.name,
      (route) => false,
    );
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 80),
                  Text(
                    "Change Your Password",
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  Text(
                    "The Password must be contain 6 digit with special and number character (/*-+!@#%^&*()) (1234567890) anything.. Example : @N%LN_120N#%JR&",
                    style: Theme.of(
                      context,
                    ).textTheme.titleSmall?.copyWith(color: Colors.grey),
                    textAlign: TextAlign.start,
                  ),
                  SizedBox(height: 24),
                  TextFormField(
                    controller: _passTEC,
                    decoration: InputDecoration(hintText: "New Password"),
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    controller: _conPassTEC,
                    decoration: InputDecoration(
                      hintText: "Confirm New Password",
                    ),
                  ),
                  SizedBox(height: 10),
                  FilledButton(onPressed: _moveToNext, child: Text("Confirm")),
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
    _passTEC.dispose();
    _conPassTEC.dispose();
  }
}
