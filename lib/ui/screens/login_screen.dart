import 'package:email_validator/email_validator.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:task_manager/data/model/user_model.dart';
import 'package:task_manager/ui/controller/auth_controller.dart';
import 'package:task_manager/ui/screens/forgot_pass_email_screen.dart';
import 'package:task_manager/ui/screens/main_nav_holder_screen.dart';
import 'package:task_manager/ui/screens/sign_up_screen.dart';
import 'package:task_manager/ui/widget/background_image.dart';

import '../../data/services/api_caller.dart';
import '../../data/utils/urls.dart';
import '../widget/centered_progress.dart';
import '../widget/snack_message.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  static const name = "/Login";

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailTEC = TextEditingController();
  final TextEditingController _passwordTEC = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool signUpInProgress = false;

  //==================================================================

  Future<void> _login() async {


    signUpInProgress = true;
    setState(() {});
    Map<String, dynamic> jsonBody = {
      "email": _emailTEC.text,
      "password": _passwordTEC.text,
    };
    final ApiResponse response = await ApiCaller.postRequest(
      url: Urls.loginUrl,
      body: jsonBody,
    );


    if (response.isSuccessful && response.responseData['status'] == 'success') {
      showSnack(context, "Login Successful");

      UserModel? userModel = UserModel.fromJson(response.responseData['data']);
      String? token = response.responseData['token'];

      await AuthController.saveUserData(userModel, token!);


      Navigator.pushNamedAndRemoveUntil(
        context,
        MainNavHolderScreen.name, (route) => false,
      );
    } else {
      showSnack(context, response.errorMessage);
      Logger logger = Logger();
      logger.i(response.errorMessage);
    }

    signUpInProgress = false;
    setState(() {});
  }


  _moveToNext() {
    if(_formKey.currentState!.validate())
      _login();

  }

  _moveToSignUpScreen() {
    Navigator.pushReplacementNamed(context, SignUpScreen.name);
  }

  _moveToForgotPassEmailVerify() {
    Navigator.pushNamed(context, ForgotPassEmailScreen.name);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                      "Get Started with",
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    SizedBox(height: 24),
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
                      decoration: InputDecoration(hintText: "Email"),
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      controller: _passwordTEC,
                      obscureText: true,
                      validator: (value) {
                        if (value!.length < 6 ?? false) {
                          return "Enter Valid Password";
                        }
                        return null;
                      },
                      decoration: InputDecoration(hintText: "Password"),
                    ),
                    SizedBox(height: 10),
                    Visibility(
                      visible: signUpInProgress == false,
                      replacement: CenteredProgress(),
                      child: FilledButton(
                        onPressed: _moveToNext,
                        child: Text("Login"),
                      ),
                    ),
                    Center(
                      child: Column(
                        children: [
                          SizedBox(height: 25),
                          TextButton(
                            onPressed: _moveToForgotPassEmailVerify,//10/35
                            child: Text(
                              "Forgot Password?",
                              style: TextStyle(color: Colors.grey),
                            ),
                          ),
                          RichText(
                            text: TextSpan(
                              text: "Don't have an Account? ",
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                              children: [
                                TextSpan(
                                  text: "SignUp",
                                  style: TextStyle(color: Colors.green),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = _moveToSignUpScreen,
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
      ),
    );
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _emailTEC.dispose();
    _passwordTEC.dispose();
  }
}
