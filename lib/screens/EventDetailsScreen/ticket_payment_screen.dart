import 'dart:convert';

import 'package:dotted_line/dotted_line.dart';
import 'package:eventup/screens/EventDetailsScreen/ticket_booking_controller.dart';
import 'package:eventup/services/apiservices.dart';
import 'package:eventup/screens/EventDetailsScreen/ticket_booking_success_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Detailorder extends StatefulWidget {
  final String eventname;
  final String imageurl;
  final int price;
  final String ticketCategoryName;
  final int totalticket;
  final String date;
  final String ticketBreakdown;
  final String namecontroller;
  final String emailcontroller;
  final String numbercontroller;
  const Detailorder(
    this.eventname,
    this.imageurl,
    this.price,
    this.ticketCategoryName,
    this.totalticket,
    this.date,
    this.ticketBreakdown,
    this.namecontroller,
    this.emailcontroller,
    this.numbercontroller, {
    super.key,
  });

  @override
  State<Detailorder> createState() => _DetailorderState();
}

class _DetailorderState extends State<Detailorder> {
  final int fees = 50;
  late Razorpay razorpay = Razorpay();
  final TicketBookingController controller =
      Get.find<TicketBookingController>();

  // Future<void> saveTicket() async {
  //   final prefs = await SharedPreferences.getInstance();

  //   List<String> tickets = prefs.getStringList('booked_tickets') ?? [];

  //   final Map<String, dynamic> newTicket = {
  //     "eventName": widget.eventname,
  //     "image": widget.imageurl,
  //     "date": widget.date,
  //     "regular": controller.selectedTicketsPayload['regular'],
  //     "silver": controller.selectedTicketsPayload['silver'],
  //     "gold": controller.selectedTicketsPayload['gold'],
  //     "totalPrice": widget.price + fees * widget.totalticket,
  //   };

  //   tickets.add(jsonEncode(newTicket));

  //   await prefs.setStringList('booked_tickets', tickets);
  // }
  Future<void> saveTicket(int ticketId) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> tickets = prefs.getStringList('booked_tickets') ?? [];

    final Map<String, dynamic> newTicket = {
      "id": ticketId,
      "eventName": widget.eventname,
      "image": widget.imageurl,
      "date": widget.date,
      "regular": controller.selectedTicketsPayload['regular'],
      "silver": controller.selectedTicketsPayload['silver'],
      "gold": controller.selectedTicketsPayload['gold'],
      "totalPrice": widget.price + (fees * widget.totalticket),
    };

    tickets.add(jsonEncode(newTicket));
    await prefs.setStringList('booked_tickets', tickets);
  }

  Future<void> ticketBook() async {
    final Map<String, dynamic> tickets = controller.selectedTicketsPayload;
    try {
      debugPrint(' ticketBook started');
      final pref = await SharedPreferences.getInstance();
      final userId = pref.getInt('id');
      final eventId = pref.getInt('selected_event_id');
      debugPrint(' userId: $userId');
      debugPrint(' eventId: $eventId');
      debugPrint(' email: ${widget.emailcontroller}');
      debugPrint(' number: ${widget.numbercontroller}');
      debugPrint(' category: ${widget.ticketBreakdown}');
      debugPrint(' name: ${widget.namecontroller}');

      debugPrint(' fees: ${fees * widget.totalticket}');

      debugPrint(' total: ${widget.price + fees * widget.totalticket}');

      debugPrint(' gold: ${tickets['gold']}');

      debugPrint(' silver: ${tickets['silver']}');
      debugPrint(' regular: ${tickets['regular']}');

      if (userId == null || eventId == null) {
        Get.snackbar(
          'Error',
          'User or Event not found',
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }

      final response = await http.post(
        Uri.parse(Apiservices.ticketBook),
        headers: {'Content-type': 'application/json'},
        body: jsonEncode({
          "user_id": userId,
          "name": widget.namecontroller,
          "email": widget.emailcontroller,
          "number": widget.numbercontroller,
          "event_id": eventId,
          "category": widget.ticketBreakdown,
          "regular": tickets['regular'],
          "silver": tickets['silver'],
          "gold": tickets['gold'],
          "fees": fees * widget.totalticket,
          "total": widget.price + fees * widget.totalticket,
        }),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        final int ticketIdFromBackend = responseData['id'];

        await saveTicket(ticketIdFromBackend);

        Get.off(() => const OrderSuccessScreen());
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('${response.statusCode}')));
      }
    } catch (e) {
      debugPrint('Ticket booking error: $e');
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e')));
    }
  }

  @override
  void initState() {
    super.initState();

    razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, () {});
    razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, () {});
    razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, () {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Detail Order'),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.transparent, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: Color.fromARGB(24, 24, 6, 6),
                    blurRadius: 24,
                    offset: Offset(0, 12),
                  ),
                ],
              ),

              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.calendar_month_outlined,
                              color: Colors.grey,
                            ),
                            Text(
                              widget.date,
                              style: TextStyle(color: Colors.grey),
                            ),
                            const SizedBox(width: 5),
                            Icon(Icons.access_time, color: Colors.grey),
                            Text(
                              '10:00 to 12:00',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            widget.eventname,
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(11),
                          child: Image.network(
                            widget.imageurl,
                            height: 80,
                            width: 60,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'Order summary',
                style: TextStyle(fontWeight: FontWeight.w500, fontSize: 20),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(width: 1, color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Text(
                              ' ${widget.ticketBreakdown}',
                              style: TextStyle(color: Colors.grey),
                            ),
                            const Spacer(),
                            Text(
                              ' ${widget.price}',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Text(
                              'Subtotal',
                              style: TextStyle(color: Colors.grey),
                            ),
                            const Spacer(),
                            Text(
                              '${widget.price}',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Text('Fees', style: TextStyle(color: Colors.grey)),
                            const Spacer(),
                            Text(
                              '${fees * widget.totalticket}',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),

                      DottedLine(
                        dashGapLength: 3,
                        lineThickness: 2,
                        dashColor: Colors.grey.shade300,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 16.0,
                              ),
                              child: Text(
                                'Total',
                                style: TextStyle(color: Colors.grey),
                              ),
                            ),
                            const Spacer(),
                            Text(
                              '${widget.price + fees * widget.totalticket}',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(22.0),
        decoration: const BoxDecoration(
          color: Color.fromARGB(255, 255, 255, 255),
          boxShadow: [
            BoxShadow(
              color: Color.fromARGB(24, 24, 6, 6),
              blurRadius: 24,
              offset: Offset(0, 12),
            ),
          ],
        ),
        child: Row(
          children: [
            Text(
              '₹ ${widget.price + fees * widget.totalticket}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const Spacer(),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6656C0),
                disabledBackgroundColor: Colors.grey,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),

              onPressed: () {
                ticketBook();
                // Get.to(() => const OrderSuccessScreen());
              },
              child: const Text(
                'Place Order',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
