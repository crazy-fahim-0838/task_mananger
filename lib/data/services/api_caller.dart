import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:http/http.dart';
import 'package:logger/logger.dart';
import 'package:task_manager/my_app.dart';
import 'package:task_manager/ui/controller/auth_controller.dart';
import 'package:task_manager/ui/screens/login_screen.dart';
//
class ApiCaller {
  static final Logger _logger = Logger();

  static Future<ApiResponse> getRequest({required String url}) async {
    try {
      Uri uri = Uri.parse(url);
      _logRequest(url);
      Response response = await get(
        uri,
        headers: {
          'token': AuthController.accessToken ?? '',
        },
      );
      _logResponse(url, response);
      _logResponse2(uri, response);
      final int statusCode = response.statusCode;

      if (statusCode == 200) {
        final decodedData = jsonDecode(response.body);
        return ApiResponse(
          isSuccessful: true,
          responseCode: response.statusCode,
          responseData: decodedData,
        );
      } else if (statusCode == 401) {
        await _goToLogin();
        return ApiResponse(
          isSuccessful: false,
          responseCode: response.statusCode,
          responseData: null,
          errorMessage: "Un-Authorize",
        );
      } else {
        final decodedData = jsonDecode(response.body);
        return ApiResponse(
          isSuccessful: false,
          responseCode: response.statusCode,
          responseData: decodedData,
          errorMessage: decodedData['data'],
        );
      }
    } on Exception catch (e) {
      // TODO
      return ApiResponse(
        isSuccessful: false,
        responseCode: -1,
        responseData: null,
        errorMessage: e.toString(),
      );
    }
  }

  static Future<ApiResponse> postRequest({
    required String url,
    Map<String, dynamic>? body,
  }) async {
    try {
      Uri uri = Uri.parse(url);
      _logRequest(url, body: body);
      Response response = await post(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'token': AuthController.accessToken ?? '',
        },
        body: jsonEncode(body),
      );
      _logResponse(url, response);
      final int statusCode = response.statusCode;

      if (statusCode == 200 || statusCode == 201) {
        final decodedData = jsonDecode(response.body);
        return ApiResponse(
          isSuccessful: true,
          responseCode: response.statusCode,
          responseData: decodedData,
        );
      } else if (statusCode == 401) {
        await _goToLogin();
        return ApiResponse(
          isSuccessful: false,
          responseCode: response.statusCode,
          responseData: null,
          errorMessage: "Un-Authorize",
        );
      } else {
        final decodedData = jsonDecode(response.body);
        return ApiResponse(
          isSuccessful: false,
          responseCode: response.statusCode,
          responseData: decodedData,
          errorMessage: decodedData['data'],
        );
      }
    } on Exception catch (e) {
      // TODO
      return ApiResponse(
        isSuccessful: false,
        responseCode: -1,
        responseData: null,
        errorMessage: e.toString(),
      );
    }
  }

  static _logRequest(String url, {Map<String, dynamic>? body}) {
    _logger.i(
      "URL => $url"
          "\nBody => $body",
    );
  }

  static _logResponse(String url, Response response) {
    _logger.i(
      "URI => $url"
          "\nStatus => ${response.statusCode}"
          "\nResponse => ${response.body}",
    );
  }

  static _logResponse2(Uri url, Response response) {
    _logger.i(
      "URL => $url"
          "\nStatus => ${response.statusCode}"
          "\nResponse => ${response.body}",
    );
  }

  static Future<void> _goToLogin() async {
    await AuthController.clearUserData();

    Navigator.pushNamedAndRemoveUntil(
      TaskManager.navigatorS.currentContext!,
      LoginScreen.name,
          (predicate) => false,
    );
  }
}

class ApiResponse {
  final bool isSuccessful;
  final int responseCode;
  final dynamic responseData;
  final String? errorMessage;

  ApiResponse({
    required this.isSuccessful,
    required this.responseCode,
    required this.responseData,
    this.errorMessage = "Something went error",
  });
}