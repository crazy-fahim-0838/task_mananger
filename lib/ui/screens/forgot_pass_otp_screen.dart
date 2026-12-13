import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:task_manager/ui/screens/login_screen.dart';
import 'package:task_manager/ui/screens/sign_up_screen.dart';
import 'package:task_manager/ui/widget/background_image.dart';

import '../../data/services/api_caller.dart';
import '../../data/utils/urls.dart';
import '../widget/centered_progress.dart';
import '../widget/snack_message.dart';
import 'forgot_pass_new_pass_screen.dart';

class ForgotPassOTPScreen extends StatefulWidget {
  const ForgotPassOTPScreen({super.key});

  static const name = "/ForgotPassOPT";


  @override
  State<ForgotPassOTPScreen> createState() => _ForgotPassOTPScreenState();
}

class _ForgotPassOTPScreenState extends State<ForgotPassOTPScreen> {
  final PinInputController _otpTEC = PinInputController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  late final String? email;

  bool recoveryEmailOTPProgress = false;
  //==================================================================
  _moveToNext() {
    if(_formKey.currentState!.validate()){
      _recoveryEmailOTPVerify();
    }
  }

  Future<void> _recoveryEmailOTPVerify() async {
    recoveryEmailOTPProgress = true;
    setState(() {});

    final ApiResponse response = await ApiCaller.getRequest(
        url: Urls.recoveryOTPUrl(email!, _otpTEC.text.trim())
    );
    if (response.isSuccessful) {
      _otpTEC.clear();
      showSnack(context, 'OTP Successful');
      Navigator.pushReplacementNamed(context, ForgotPassNewPassScreen.name);
    } else {
      showSnack(context, response.errorMessage);
    }

    recoveryEmailOTPProgress = false;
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
    email = ModalRoute.of(context)?.settings.arguments as String?;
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
                    "Varify OTP",
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  Text(
                    "A 6 digit Email has been send your Email Address",
                    style: Theme.of(
                      context,
                    ).textTheme.titleSmall?.copyWith(color: Colors.grey),
                  ),
                  SizedBox(height: 24),
                  Center(
                    child: MaterialPinField(
                      pinController: _otpTEC,
                      length: 6,
                      theme: MaterialPinTheme(
                        shape: MaterialPinShape.outlined,
                        fillColor: Colors.white,
                        focusedBorderColor: Colors.green,
                        followingFillColor: Colors.white,
                        filledFillColor: Colors.white,
                        completeBorderColor: Colors.black,
                        completeFillColor: Colors.white,
                        focusedFillColor: Colors.green.shade50,
                        cellSize: Size(45, 45),
                        cursorColor: Colors.green,
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),

                  SizedBox(height: 10),
                  Visibility(
                    visible: recoveryEmailOTPProgress == false,
                    replacement: CenteredProgress(),
                    child: FilledButton(
                      onPressed: _moveToNext,
                      child: Text("Set Pass"),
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
    _otpTEC.dispose();
  }
}
