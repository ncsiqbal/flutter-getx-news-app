import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../../../routes/app_pages.dart';
import '../../../services/auth_service.dart';

class LoginController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  var emailError = RxnString();
  var passwordError = RxnString();
  var isPasswordVisible = false.obs;

  final AuthService auth = AuthService();

  void login() {
    emailError.value = null;
    passwordError.value = null;

    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty) {
      emailError.value = "Please fill in these fields";
      return;
    }

    if (!email.contains("@")) {
      emailError.value = "Email not registered";
      return;
    }

    if (password.length < 8) {
      passwordError.value = "The password must be 8 characters";
      return;
    }

    // ✔ Simpan token (dummy)
    auth.saveToken("TOKEN_123456");

    // ✔ Notifikasi sukses
    Get.snackbar("Success", "Login berhasil!");

    // ✔ Arahkan ke DASHBOARD
    Future.delayed(const Duration(milliseconds: 500), () {
      Get.offAllNamed(Routes.DASHBOARD);
    });
  }

  void togglePassword() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }
}
