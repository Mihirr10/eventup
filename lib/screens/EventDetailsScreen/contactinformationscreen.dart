import 'dart:convert';

import 'package:eventup/repository/apiservices.dart';
import 'package:eventup/screens/EventDetailsScreen/detailorder.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class Contactinformationscreen extends StatefulWidget {
  final String eventname;
  final String imageurl;
  final int price;
  final String ticketCategoryName;
  final int totalticket;
  final String date;
  const Contactinformationscreen(
    this.eventname,
    this.imageurl,
    this.price,
    this.ticketCategoryName,
    this.totalticket,
    this.date, {
    super.key,
  });

  @override
  State<Contactinformationscreen> createState() =>
      _ContactinformationscreenState();
}

class _ContactinformationscreenState extends State<Contactinformationscreen> {
  final formkey = GlobalKey<FormFieldState>();
  final TextEditingController namecontroller = TextEditingController();
  final TextEditingController emailcontroller = TextEditingController();
  final TextEditingController numbercontroller = TextEditingController();

  Future<void> registerForEvent() async {
    if (!formkey.currentState!.validate()) return;

    String apiUrl = Apiservices.signup;

    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "name": namecontroller.text.trim(),
          "email": emailcontroller.text.trim(),
          "number": numbercontroller.text.trim(),
          "price": 'price',
        }),
      );

      final data = jsonDecode(response.body);
      if ((response.statusCode == 200 || response.statusCode == 201)) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(data['message']), backgroundColor: Colors.red),
        );

        await Future.delayed(const Duration(seconds: 1));
      } else {
        final error = jsonDecode(response.body);

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('$error')));
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e')));
    }
  }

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
                  decoration: InputDecoration(
                    fillColor: Colors.grey.shade50,
                    filled: true,
                    prefixIcon: Icon(Icons.person_outline, color: Colors.grey),
                    hint: Text(
                      'eventup',
                      style: TextStyle(color: Colors.black),
                    ),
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
                  decoration: InputDecoration(
                    fillColor: Colors.grey.shade50,
                    filled: true,
                    prefixIcon: Icon(Icons.email_outlined, color: Colors.grey),
                    hint: Text(
                      'eventup@gmail.com',
                      style: TextStyle(color: Colors.black),
                    ),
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
                  decoration: InputDecoration(
                    fillColor: Colors.grey.shade50,
                    filled: true,
                    prefixIcon: Icon(Icons.call_outlined, color: Colors.grey),
                    hint: Text(
                      '8989080890',
                      style: TextStyle(color: Colors.black),
                    ),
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
              '₹ ${widget.price}',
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
