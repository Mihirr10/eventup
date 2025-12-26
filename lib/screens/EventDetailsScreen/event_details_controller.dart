import 'dart:convert';

import 'package:eventup/screens/HomeScreen/event_controller.dart';
import 'package:eventup/services/apiservices.dart';
import 'package:eventup/services/authentication_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class EventDetailsController extends GetxController {
  final EventController eventController = Get.find<EventController>();

  final RxBool isLoading = false.obs;
  final RxInt eventId = 0.obs;

  bool get isFavorite =>
      eventController.favoritedEventIds.contains(eventId.value);

  BuildContext? get context => null;

  void init(int id) {
    eventId.value = id;
  }

  Future<void> addToFavorite() async {
    if (isFavorite) {
      Get.snackbar(
        'Already Added',
        'Event is already in favorites',
        snackPosition: SnackPosition.BOTTOM,
      );

      return;
    }

    isLoading.value = true;

    try {
      final pref = await SharedPreferences.getInstance();
      final userId = pref.getInt('id');
      final token = await AuthenticationService.getToken();

      if (userId == null || token == null) {
        throw Exception('User not authenticated');
      }

      final response = await http.post(
        Uri.parse(Apiservices.favoriteEvent),
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode({"id": eventId.value, "userid": userId}),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          data['status'] == 'success') {
        eventController.favoritedEventIds.add(eventId.value);

        // Get.snackbar(
        //   'Success',
        //   'Event added to favorites',
        //   snackPosition: SnackPosition.BOTTOM,
        // );

        ScaffoldMessenger.of(
          context!,
        ).showSnackBar(SnackBar(content: Text('Event has added')));
      } else {
        throw Exception(data['message'] ?? 'Failed to add favorite');
      }
    } catch (e) {
      Get.snackbar('Error', e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }
}
