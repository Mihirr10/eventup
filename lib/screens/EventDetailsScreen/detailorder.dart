import 'dart:convert';

import 'package:dotted_line/dotted_line.dart';
import 'package:eventup/screens/EventDetailsScreen/ordersuccessscreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:razorpay_flutter/razorpay_flutter.dart';

class Detailorder extends StatefulWidget {
  final String eventname;
  final String imageurl;
  final int price;
  final String ticketCategoryName;
  final int totalticket;
  final String date;

  const Detailorder(
    this.eventname,
    this.imageurl,
    this.price,
    this.ticketCategoryName,
    this.totalticket,
    this.date, {
    super.key,
  });

  @override
  State<Detailorder> createState() => _DetailorderState();
}

class _DetailorderState extends State<Detailorder> {
  final int fees = 50;
  late Razorpay razorpay = Razorpay();

  Future<void> createOrder() async {
    final response = await http.post(
      Uri.parse('uri'),
      headers: {'Content-type': 'application/json'},
      body: jsonEncode({"amount": widget.price + fees}),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("order creation failed");
    }
  }

  Future<void> verifyPayment({
    required String orderId,
    required String paymentId,
    required String signature,
  }) async {
    final response = await http.post(
      Uri.parse('uri'),
      headers: {"Content-type": "application/json"},
      body: jsonEncode({
        "razorpay_order_id": orderId,
        "razorpay_payment_id": paymentId,
        "Signature": signature,
      }),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Verification of payment failed");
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
                              '${widget.totalticket} x ${widget.ticketCategoryName}',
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
              '₹ ${widget.price + fees}',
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
                Get.to(() => const OrderSuccessScreen());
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
