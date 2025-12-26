import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:eventup/model/agenda.dart';
import 'package:eventup/screens/EventDetailsScreen/event_details_controller.dart';
import 'package:eventup/services/apiservices.dart';
import 'package:eventup/screens/EventDetailsScreen/payment_screen.dart';
import 'package:eventup/screens/HomeScreen/event_controller.dart';
import 'package:eventup/services/authentication_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:readmore/readmore.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class Eventdetails extends StatefulWidget {
  final String description;
  final String imageurl;
  final String name;
  final String date;
  final String location;
  final int id;
  final int price;
  final List<Agenda> agendaList;
  const Eventdetails(
    this.description,
    this.imageurl,
    this.name,
    this.date,
    this.location,
    this.id,
    this.price,
    this.agendaList, {
    super.key,
  });

  @override
  State<Eventdetails> createState() => _EventdetailsState();
}

class _EventdetailsState extends State<Eventdetails> {
  final EventController favoriteController = Get.put(EventController());
  EventDetailsController eventDetailsController = Get.put(
    EventDetailsController(),
  );
  late List<Agenda> finalAgendaList;

  bool get isFavorite {
    return favoriteController.favoritedEventIds.contains(widget.id);
  }

  Future<void> sendData() async {
    if (isFavorite) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Event is already added to favorites')),
      );

      return;
    }
    String apiUrl = Apiservices.favoriteEvent;

    final pref = await SharedPreferences.getInstance();
    final id = pref.getInt('id');
    final token = await AuthenticationService.getToken();

    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode({"id": widget.id, "userid": id}),
      );

      final data = jsonDecode(response.body);

      if ((response.statusCode == 200 || response.statusCode == 201) ||
          data['status'] == 'success') {
        favoriteController.favoritedEventIds.add(widget.id);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Event Has been added to favorites'),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        final error = jsonDecode(response.body);
        Get.snackbar('Error', 'Error ${error['message']}');
      }
    } catch (e) {
      Get.snackbar(
        'Something went wrong',
        '$e exception occured',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  @override
  void initState() {
    super.initState();

    if (widget.agendaList.isNotEmpty) {
      finalAgendaList = widget.agendaList;
    } else {
      final controller = Get.find<EventController>();

      final matchedEvent = controller.allevents.firstWhereOrNull(
        (e) => e.eventId == widget.id,
      );

      finalAgendaList = matchedEvent?.agendaList ?? [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      extendBodyBehindAppBar: false,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(11),
              ),
              child: Obx(
                () => IconButton(
                  onPressed: () async {
                    if (!isFavorite) {
                      await sendData();
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'To remove Event go to the favorite screen and swipe',
                          ),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  },
                  icon: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_outline,
                    color: isFavorite ? Colors.red : Colors.grey,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),

      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.name,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 15),

              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(11),
                ),
                clipBehavior: Clip.antiAlias,
                child: CachedNetworkImage(
                  imageUrl: widget.imageurl,
                  fit: BoxFit.cover,

                  placeholder: (context, url) =>
                      Center(child: CircularProgressIndicator()),

                  errorWidget: (context, url, error) =>
                      Icon(Icons.broken_image, size: 40, color: Colors.grey),
                ),
              ),

              const SizedBox(height: 25),

              Text(
                'About this event',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 10),
              ReadMoreText(
                widget.description,
                trimMode: TrimMode.Line,
                trimLines: 2,
                trimCollapsedText: '\nShow More',
                trimExpandedText: '\nShow Less',
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 15,
                  height: 1.4,
                ),
                moreStyle: const TextStyle(
                  color: Color(0xFF6656C0),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
                lessStyle: const TextStyle(
                  color: Color(0xFF6656C0),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 20),

              Text(
                'Time Of This Event',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 15),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Column(
                  children: [
                    Text(
                      widget.date,
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              Text(
                'Location',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 5),

              Text(widget.location, style: TextStyle(color: Colors.grey)),

              const SizedBox(height: 10),

              Text(
                'Agenda',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 10),

              AgendaSection(agendaList: finalAgendaList),
            ],
          ),
        ),
      ),

      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SwipeToPayButton(
            widget.name,
            widget.imageurl,
            widget.price,
            widget.date,
            widget.id,
          ),
        ),
      ),
    );
  }
}

class AgendaSection extends StatelessWidget {
  final List<Agenda> agendaList;

  const AgendaSection({super.key, required this.agendaList});

  @override
  Widget build(BuildContext context) {
    if (agendaList.isEmpty) {
      return const Text(
        "No agenda available",
        style: TextStyle(color: Colors.grey),
      );
    }

    return SizedBox(
      height: 210,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: agendaList.length,
        padding: const EdgeInsets.only(left: 10),
        itemBuilder: (context, index) {
          final item = agendaList[index];
          return Container(
            width: 170,
            margin: const EdgeInsets.only(right: 15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  blurRadius: 4,
                  color: Colors.black12,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(12),
                  ),
                  child: Image.network(
                    item.imageUrl,
                    height: 110,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.agenda,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Row(
                        children: [
                          Icon(Icons.access_time, size: 14, color: Colors.grey),
                          SizedBox(width: 4),
                          Text(
                            "${item.startTime} - ${item.endTime}",
                            style: TextStyle(color: Colors.grey, fontSize: 13),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
