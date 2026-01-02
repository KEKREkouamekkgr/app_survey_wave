import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wave_center/app/services/auth_services.dart';

class LoginController extends GetxController {
  //TODO: Implement LoginController
  final AuthServices authServices = Get.put(AuthServices());
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  var isPasswordVisible = false.obs;
  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  login(String email, String password) {
    return authServices.loginOfflineFirst(email, password);
  }

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void clearControllers() {
    emailController.clear();
    passwordController.clear();
  }

  logout() {
    return authServices.logout();
  }





}
