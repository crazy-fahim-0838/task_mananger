import 'package:flutter/material.dart';

showSnack(BuildContext context, message){
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}
