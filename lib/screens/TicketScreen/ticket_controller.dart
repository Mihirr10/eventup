import 'dart:convert';
import 'package:eventup/services/apiservices.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class TicketBookController extends GetxController {
  var tickets = <Map<String, dynamic>>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    loadTickets();
  }

  Future<void> loadTickets() async {
    try {
      isLoading(true);
      final prefs = await SharedPreferences.getInstance();
      final List<String> storedTickets =
          prefs.getStringList('booked_tickets') ?? [];

      tickets.value = storedTickets
          .map((e) => jsonDecode(e) as Map<String, dynamic>)
          .toList();
    } finally {
      isLoading(false);
    }
  }

  Future<void> cancelTicket(Map<String, dynamic> ticket) async {
    final pref = await SharedPreferences.getInstance();
    final userId = pref.getInt('id');
    final eventId = pref.getInt('selected_event_id');

    final Map<String, dynamic> cancelData = {
      "user_id": userId,
      "ticket_id": ticket['id'],
      "event_id": eventId,
      "regular": ticket['regular'] ?? 0,
      "silver": ticket['silver'] ?? 0,
      "gold": ticket['gold'] ?? 0,
    };

    try {
      final response = await http.post(
        Uri.parse(Apiservices.cancleTicket),
        headers: {'Content-type': 'application/json'},
        body: jsonEncode(cancelData),
      );

      if (response.statusCode == 200) {
        tickets.remove(ticket);

        final List<String> updatedList = tickets
            .map((e) => jsonEncode(e))
            .toList();
        await pref.setStringList('booked_tickets', updatedList);

        Get.snackbar("Success", "Ticket cancelled successfully");
      } else {
        Get.snackbar("Error", "Server rejected cancellation");
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to connect to server: $e");
    }
  }
}
