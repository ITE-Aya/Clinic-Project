

import 'package:flutter/material.dart';
import 'package:get/get.dart';


import '../../modules/auth/presentation/screens/login_screen.dart';
import '../storage/storage_handler.dart';

class AuthMiddleware extends GetMiddleware {

  AuthMiddleware._();
  static AuthMiddleware? _middleware;
  factory AuthMiddleware() => _middleware ??= AuthMiddleware._();

  @override
  RouteSettings? redirect(String? route) {
    if(StorageHandler().hasToken) {
      return null;
    }
    return const RouteSettings(name:LoginScreen.name);
  }
}

