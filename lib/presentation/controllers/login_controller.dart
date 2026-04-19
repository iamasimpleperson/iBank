import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../routes/app_routes.dart';

class LoginController extends GetxController {
  // Form Input Controllers
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  // Observable state fields
  var isLoading = false.obs;
  var isPasswordHidden = true.obs; // Default to hide password

  @override
  void onClose() {
    // Dispose of the text controllers when the GetxController is removed from memory
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  // Method to toggle password text visibility
  void togglePasswordVisibility() {
    isPasswordHidden.value = !isPasswordHidden.value;
  }

  // Mock login method
  Future<void> login() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    // Basic Input Validation
    if (email.isEmpty || password.isEmpty) {
      Get.snackbar(
        'Validation Error',
        'Please enter both your email and password.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
      );
      return;
    }

    try {
      isLoading(true);

      // Simulate a network API call delay (e.g., 2 seconds)
      await Future.delayed(const Duration(seconds: 2));

      // Simulated Authentication Logic
      // Assuming test@ibank.com and 'password123' are the correct credentials
      if (email == 'user@ibank.com' && password == '123456') {
        Get.snackbar(
          'Success',
          'Successfully logged in!',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green.withValues(alpha: 0.8),
          colorText: Colors.white,
        );

        // Navigate to the Home Screen and remove the login screen from the history stack
        Get.offAllNamed(AppRoutes.home);
      } else {
        Get.snackbar(
          'Authentication Failed',
          'Incorrect email or password.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.withOpacity(0.8),
          colorText: Colors.white,
        );
      }
    } catch (e) {
      // Handle unforeseen errors
      Get.snackbar(
        'Error',
        'An error occurred: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
      );
    } finally {
      isLoading(
        false,
      ); // Make sure to disable loading state regardless of outcome
    }
  }

  // Mock register method
  Future<void> register() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    // Basic Input Validation
    if (email.isEmpty || password.isEmpty) {
      Get.snackbar(
        'Validation Error',
        'Please enter both your email and password.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
      );
      return;
    }

    try {
      isLoading(true);

      // Simulate a network API call delay (e.g., 2 seconds)
      await Future.delayed(const Duration(seconds: 2));

      Get.snackbar(
        'Success',
        'Account created! Please log in.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green.withOpacity(0.8),
        colorText: Colors.white,
      );

      // Clear the inputs and navigate back to the Login Screen
      emailController.clear();
      passwordController.clear();
      Get.offAllNamed(AppRoutes.login);
    } catch (e) {
      // Handle unforeseen errors
      Get.snackbar(
        'Error',
        'An error occurred: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
      );
    } finally {
      isLoading(false);
    }
  }
}
