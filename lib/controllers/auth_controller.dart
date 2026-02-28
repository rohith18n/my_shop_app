import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/api_service.dart';

class AuthController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  var isLoading = false.obs;
  var isPasswordVisible = false.obs;

  var emailError = ''.obs;
  var passwordError = ''.obs;

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  Future<void> login() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    emailError.value = '';
    passwordError.value = '';

    bool hasError = false;

    if (email.isEmpty) {
      emailError.value = 'Please enter an email';
      hasError = true;
    }

    if (password.isEmpty) {
      passwordError.value = 'Please enter a password';
      hasError = true;
    }

    if (hasError) return;

    isLoading.value = true;
    try {
      // API call to login
      final response = await ApiService.login(email, password);

      // The API returns { "success": 0, "message": "..." } on failure
      if (response['success'] == 0 || response['success'] == false) {
        throw ApiException(response['message'] ?? 'Login failed');
      }

      // Save session credentials from the login response
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isLoggedIn', true);
      final customerData = response['customerdata'] as Map<String, dynamic>?;
      if (customerData != null) {
        await prefs.setString('userId', customerData['id']?.toString() ?? '');
        await prefs.setString(
          'userToken',
          customerData['token']?.toString() ?? '',
        );
      }

      Get.offAllNamed('/home');
    } catch (e) {
      if (e is ApiException) {
        passwordError.value = e.message;
      } else {
        passwordError.value = 'Invalid credentials or connection issue';
      }
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
