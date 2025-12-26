import 'dart:convert';
import 'package:eventup/model/event.dart';
import 'package:eventup/model/favoriteevent.dart';
import 'package:eventup/model/favorites.dart';
import 'package:eventup/services/apiservices.dart';
import 'package:eventup/services/authentication_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class EventController extends GetxController {
  var allevents = <Event>[].obs;
  var filteredEvents = <Event>[].obs;
  var searchedFilteredEvents = <Event>[].obs;
  var isLoading = true.obs;
  var searchedEvents = <Event>[].obs;
  RxString searchQuery = ''.obs;
  var groupedFavorites = <Favorites>[].obs;

  var favoritedEventIds = <int>{}.obs;

  var selectedCategory = "All Categories".obs;

  Future<void> fetchEvents() async {
    try {
      final token = await AuthenticationService.getToken();
      final response = await http.get(
        Uri.parse(Apiservices.allevents),
        headers: {"Authorization": "Bearer $token"},
      );

      final jsonResponse = jsonDecode(response.body);
      if ((response.statusCode == 200) || jsonResponse['status'] == true) {
        final List eventData = jsonResponse;
        print(jsonResponse);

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
    fetchFavorites();
    super.onInit();

    debounce(searchQuery, (value) {
      searchByName(value);
    }, time: const Duration(milliseconds: 400));
  }

  Future<void> fetchFavorites() async {
    try {
      isLoading.value = true;

      final pref = await SharedPreferences.getInstance();
      final userId = pref.getInt('id');
      final token = await AuthenticationService.getToken();
      final response = await http.get(
        Uri.parse('${Apiservices.getfavoriteEvent}?user_id=$userId'),
        headers: {"Authorization": "Bearer $token"},
      );

      if (response.statusCode == 200) {
        final List jsonResponse = jsonDecode(response.body);
        print(jsonResponse);

        Map<String, List<FavoriteEvent>> groupedMap = {};

        favoritedEventIds.clear();

        for (var item in jsonResponse) {
          String date = item['created_at'].toString().split('T')[0];
          List<FavoriteEvent> events = [];
          if (item['favorite'] != null) {
            events = [FavoriteEvent.fromJson(item['favorite'], item['id'])];
            int eventId = item['favorite']['id'] as int;
            favoritedEventIds.add(eventId);
          }

          if (groupedMap.containsKey(date)) {
            groupedMap[date]!.addAll(events);
          } else {
            groupedMap[date] = events;
          }
        }

        groupedFavorites.value = groupedMap.entries
            .map(
              (e) => Favorites(
                favoriteId: 0,
                date: e.key,
                favoriteEvents: e.value,
              ),
            )
            .toList();

        groupedFavorites.sort((a, b) => b.date.compareTo(a.date));
      } else {
        _showErrorToast('Server Error: ${response.statusCode}');
      }
    } catch (e) {
      _showErrorToast(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> deleteFavorite(int favoriteId) async {
    final token = await AuthenticationService.getToken();
    try {
      final response = await http.get(
        Uri.parse('${Apiservices.delete}/$favoriteId'),
        headers: {"Authorization": "Bearer $token"},
      );

      final data = jsonDecode(response.body);

      if ((response.statusCode == 200) || data['status'] == true) {
        await fetchFavorites();
        return true;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }

  void _showErrorToast(String message) {
    _showBottomSheetToast("Error", message, Colors.red);
  }

  void _showBottomSheetToast(String title, String message, Color color) {
    Future.delayed(const Duration(milliseconds: 200), () {
      Get.bottomSheet(
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          decoration: BoxDecoration(
            color: color,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
          ),
          child: Row(
            children: [
              Icon(
                title == "Error" ? Icons.error : Icons.check_circle,
                color: Colors.white,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  "$title: $message",
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ],
          ),
        ),
        isDismissible: true,
        enableDrag: true,
        barrierColor: Colors.black.withOpacity(0.2),
      );
    });
  }
}
