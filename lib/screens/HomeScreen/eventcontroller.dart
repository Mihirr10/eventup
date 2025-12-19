import 'dart:convert';
import 'package:eventup/model/event.dart';
import 'package:eventup/repository/apiservices.dart';
import 'package:eventup/services/authenticationservice.dart';
// import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class EventController extends GetxController {
  var allevents = <Event>[].obs;
  var filteredEvents = <Event>[].obs;
  var searchedFilteredEvents = <Event>[].obs;
  var isLoading = true.obs;
  var searchedEvents = <Event>[].obs;
  RxString searchQuery = ''.obs;

  var selectedCategory = "All Categories".obs;

  Future<void> fetchEvents() async {
    try {
      final token = await AuthenticationService.getToken();
      print(token);
      final response = await http.get(
        Uri.parse(Apiservices.allevents),
        headers: {"Authorization": "Bearer $token"},
      );

      final jsonResponse = jsonDecode(response.body);
      if ((response.statusCode == 200) || jsonResponse['status'] == true) {
        final List eventData = jsonResponse;

        allevents.value = eventData.map((e) => Event.fromJson(e)).toList();

        filteredEvents.assignAll(allevents);
        searchedFilteredEvents.assignAll(allevents);
      } else {
        // Get.snackbar('Error!', 'Server Error: ${response.statusCode}');
        throw Exception('Error ${response.statusCode}');
      }
    } catch (e) {
      // Get.snackbar('Error', e.toString());
      throw Exception('Error $e');
    } finally {
      isLoading.value = false;
    }
  }

  void filterByCategory(String category) {
    selectedCategory.value = category;

    if (category == "All Categories") {
      filteredEvents.assignAll(allevents);
    } else {
      filteredEvents.value = allevents
          .where((event) => event.category == category)
          .toList();
    }
  }

  void searchByName(String query) {
    if (query.isEmpty) {
      searchedFilteredEvents.assignAll(allevents);
    } else {
      searchedFilteredEvents.assignAll(
        allevents.where(
          (event) =>
              event.eventName.toLowerCase().contains(query.toLowerCase()),
        ),
      );
    }
  }

  List<String> getAllCategories() {
    final categories = <String>{};

    for (var event in allevents) {
      if (event.category.isNotEmpty) {
        categories.add(event.category);
      }
    }

    return ["All Categories", ...categories];
  }

  @override
  void onInit() {
    fetchEvents();
    super.onInit();

    debounce(searchQuery, (value) {
      searchByName(value);
    }, time: const Duration(milliseconds: 400));
  }
}
