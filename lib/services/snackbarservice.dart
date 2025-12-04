import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SnackbarService extends GetxService {
  void showSuccess(String message) {
    _showSnackBar(
      title: 'Success',
      message: message,
      backgroundColor: Colors.green,
      icon: const Icon(Icons.check, color: Colors.white),
    );
  }

  void showError(String message) {
    _showSnackBar(
      title: 'Error',
      message: message,
      backgroundColor: Colors.red,
      icon: const Icon(Icons.error, color: Colors.white),
    );
  }

  void _showSnackBar({
    required String title,
    required String message,
    required Color backgroundColor,
    required Widget icon,
  }) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!Get.isSnackbarOpen) {
        Get.showSnackbar(
          GetSnackBar(
            title: title,
            message: message,
            snackPosition: SnackPosition.TOP,
            backgroundColor: backgroundColor,
            margin: const EdgeInsets.all(12),
            borderRadius: 10,
            duration: const Duration(seconds: 2),
            icon: icon,
            shouldIconPulse: false,
            maxWidth: Get.width * 0.95,
          ),
        );
      }
    });
  }
}
