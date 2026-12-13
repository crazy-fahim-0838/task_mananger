import 'package:email_validator/email_validator.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:task_manager/data/services/api_caller.dart';
import 'package:task_manager/data/utils/urls.dart';
import 'package:task_manager/ui/screens/login_screen.dart';
import 'package:task_manager/ui/widget/background_image.dart';
import 'package:task_manager/ui/widget/centered_progress.dart';
import 'package:task_manager/ui/widget/snack_message.dart';
//
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  static const name = "/SignUp";

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _emailTEC = TextEditingController();
  final TextEditingController _firstNameTEC = TextEditingController();
  final TextEditingController _lastNameTEC = TextEditingController();
  final TextEditingController _mobileTEC = TextEditingController();
  final TextEditingController _passwordTEC = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool signUpInProgress = false;

  //==================================================================
  _moveToNext() {
    if (_formKey.currentState!.validate()) {
      _signUp();
    }
  }

  Future<void> _signUp() async {
    signUpInProgress = true;
    setState(() {});
    Map<String, dynamic> jsonBody = {
      "email": _emailTEC.text,
      "firstName": _firstNameTEC.text,
      "lastName": _lastNameTEC.text,
      "mobile": _mobileTEC.text,
      "password": _passwordTEC.text,
    };
    final ApiResponse response = await ApiCaller.postRequest(
      url: Urls.registrationUrl,
      body: jsonBody,
    );


    if (response.isSuccessful) {
      showSnack(context, "SignUp Successful! Now You can Login");
    } else {
      showSnack(context, response.errorMessage);
      Logger logger = Logger();
      logger.i(response.errorMessage);
    }

    signUpInProgress = false;
    setState(() {});
  }

  _moveToLoginScreen() {
    Navigator.pushReplacementNamed(context, LoginScreen.name);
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
                      "Join with Us",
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
                        child: Text("SignUp"),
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
                                    ..onTap = _moveToLoginScreen,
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
    _firstNameTEC.dispose();
    _lastNameTEC.dispose();
    _mobileTEC.dispose();
    _passwordTEC.dispose();
  }
}
