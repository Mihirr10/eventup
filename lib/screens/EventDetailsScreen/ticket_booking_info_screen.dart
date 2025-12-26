import 'package:eventup/screens/EventDetailsScreen/ticket_booking_controller.dart';
import 'package:eventup/screens/EventDetailsScreen/ticket_payment_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Contactinformationscreen extends StatefulWidget {
  final String eventname;
  final String imageurl;
  final int price;
  final String ticketCategoryName;
  final int totalticket;
  final String date;
  final String ticketBreakdown;
  const Contactinformationscreen(
    this.eventname,
    this.imageurl,
    this.price,
    this.ticketCategoryName,
    this.totalticket,
    this.date,
    this.ticketBreakdown, {
    super.key,
  });

  @override
  State<Contactinformationscreen> createState() =>
      _ContactinformationscreenState();
}

class _ContactinformationscreenState extends State<Contactinformationscreen> {
  final formkey = GlobalKey<FormState>();
  final TextEditingController namecontroller = TextEditingController();
  final TextEditingController emailcontroller = TextEditingController();
  final TextEditingController numbercontroller = TextEditingController();
  final TicketBookingController controller =
      Get.find<TicketBookingController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      appBar: AppBar(
        title: Text(
          'Contact Information',
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        scrolledUnderElevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: formkey,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Full Name', style: TextStyle(color: Colors.grey)),

                const SizedBox(height: 10),
                TextFormField(
                  controller: namecontroller,
                  validator: (v) =>
                      v == null || v.trim().isEmpty ? 'Enter your name' : null,
                  decoration: InputDecoration(
                    fillColor: Colors.grey.shade50,
                    filled: true,
                    prefixIcon: Icon(Icons.person_outline, color: Colors.grey),

                    hintText: 'Name',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(11),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                Text('Email Address', style: TextStyle(color: Colors.grey)),

                const SizedBox(height: 10),

                TextFormField(
                  controller: emailcontroller,
                  validator: (v) =>
                      v == null || v.trim().isEmpty ? 'Enter your email' : null,
                  decoration: InputDecoration(
                    fillColor: Colors.grey.shade50,
                    filled: true,
                    prefixIcon: Icon(Icons.email_outlined, color: Colors.grey),

                    hintText: 'abc@gmail.com',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(11),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                Text('Mobile Phone', style: TextStyle(color: Colors.grey)),

                const SizedBox(height: 10),

                TextFormField(
                  controller: numbercontroller,
                  validator: (v) => v == null || v.trim().isEmpty
                      ? 'Enter your number'
                      : null,
                  decoration: InputDecoration(
                    fillColor: Colors.grey.shade50,
                    filled: true,
                    prefixIcon: Icon(Icons.call_outlined, color: Colors.grey),
                    hintText: '9090090900',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(11),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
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
              '₹ ${widget.price} || ${widget.ticketBreakdown}',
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
                Get.to(
                  () => Detailorder(
                    widget.eventname,
                    widget.imageurl,
                    widget.price,
                    widget.ticketCategoryName,
                    widget.totalticket,
                    widget.date,
                    controller.ticketBreakdown,
                    namecontroller.text.trim(),
                    emailcontroller.text.trim(),
                    numbercontroller.text.trim(),
                  ),
                );
              },
              child: const Text(
                'Register',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
