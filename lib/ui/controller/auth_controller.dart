import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/model/user_model.dart';

class AuthController {

  static const String tokenKey = "token-key";
  static const String userModelKey = "user-model-key";

  static String? accessToken;
  static UserModel? userModel;

  static Future<void> saveUserData(UserModel model, String token)async {

    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();

    await sharedPreferences.setString(tokenKey, token);
    await sharedPreferences.setString(userModelKey, jsonEncode(model.toJson()));

    accessToken = token;
    userModel = model;

  }

  static Future<void> updateUserData(UserModel model)async {

    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.setString(userModelKey, jsonEncode(model.toJson()));
    userModel = model;

  }

  static Future<void> getUserData()async {

    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String? token =  sharedPreferences.getString(tokenKey);

    if(token != null){
      String? userData = sharedPreferences.getString(userModelKey);

      userModel = UserModel.fromJson(jsonDecode(userData!));
      accessToken = token;
    }

  }

  static Future<bool> isUserLoggedIn()async{
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String? token = sharedPreferences.getString(tokenKey);

    return token != null;
  }

  static Future<void> clearUserData()async{
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    sharedPreferences.clear();
  }
}