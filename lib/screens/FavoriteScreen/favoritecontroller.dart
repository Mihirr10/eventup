import 'dart:convert';
import 'package:eventup/model/favorites.dart';
import 'package:eventup/model/favoriteevent.dart';
import 'package:eventup/repository/apiservices.dart';
import 'package:eventup/services/authenticationservice.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class FavoriteController extends GetxController {
  var groupedFavorites = <Favorites>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    fetchFavorites();
    super.onInit();
  }

  Future<void> fetchFavorites() async {
    try {
      isLoading.value = true;

      final pref = await SharedPreferences.getInstance();
      final userId = pref.getInt('id');
      final token = await AuthenticationService.getToken();
      print(token);
      final response = await http.get(
        Uri.parse('${Apiservices.getfavoriteEvent}?user_id=$userId'),
        headers: {"Authorization": "Bearer $token"},
      );

      if (response.statusCode == 200) {
        final List jsonResponse = jsonDecode(response.body);

        Map<String, List<FavoriteEvent>> groupedMap = {};

        for (var item in jsonResponse) {
          String date = item['created_at'].toString().split('T')[0];
          List<FavoriteEvent> events = [];
          if (item['favorite'] != null) {
            // events = (item['favorite'] as List)
            //     .map((e) => FavoriteEvent.fromJson(e, item['id']))
            //     .toList();
            events = [FavoriteEvent.fromJson(item['favorite'], item['id'])];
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

  // Future<void> deleteFavorite(int favoriteId) async {
  //   try {
  //     final response = await http.get(
  //       Uri.parse('$baseUrl/api/delete/$favoriteId'),
  //     );

  //     if (response.statusCode == 200) {
  //       final data = jsonDecode(response.body);
  //       if (data['status'] == true) {
  //         _showSuccessToast('Event removed successfully');
  //         fetchFavorites();
  //       } else {
  //         _showErrorToast('Failed to delete event');
  //       }
  //     } else {
  //       _showErrorToast('Server Error: ${response.statusCode}');
  //     }
  //   } catch (e) {
  //     _showErrorToast(e.toString());
  //   }
  // }

  Future<bool> deleteFavorite(int favoriteId) async {
    try {
      final response = await http.get(
        Uri.parse('${Apiservices.delete}/$favoriteId'),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data['status'] == true) {
          await fetchFavorites(); // refresh list safely
          return true;
        } else {
          return false;
        }
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }

  // void _showSuccessToast(String message) {
  //   _showBottomSheetToast("Success", message, Colors.green);
  // }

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
