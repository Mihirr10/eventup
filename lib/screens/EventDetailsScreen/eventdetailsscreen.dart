import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:eventup/model/agenda.dart';
import 'package:eventup/repository/apiservices.dart';
import 'package:eventup/services/authenticationservice.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:readmore/readmore.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
// import 'package:shared_preferences/shared_preferences.dart';

class Eventdetails extends StatefulWidget {
  final int id;
  final String description;
  final String imageurl;
  final String name;
  final String date;
  final String location;
  final List<Agenda> agendaList;
  const Eventdetails(
    this.description,
    this.imageurl,
    this.name,
    this.date,
    this.location,
    this.agendaList,
    this.id, {
    super.key,
  });

  @override
  State<Eventdetails> createState() => _EventdetailsState();
}

class _EventdetailsState extends State<Eventdetails> {
  List<dynamic> eventDetails = [];
  bool isFavorite = false;

  Future<void> loadFavoriteStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      isFavorite = prefs.getBool('favorite_${widget.id}') ?? false;
    });
  }

  Future<void> saveFavoriteStatus(bool value) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('favorite_${widget.id}', value);
  }

  Future<void> sendData() async {
    String apiUrl = Apiservices.favoriteEvent;

    final pref = await SharedPreferences.getInstance();
    final id = pref.getInt('id');
    final token = await AuthenticationService.getToken();
    print(token);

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

      print(response);
      final data = jsonDecode(response.body);
      print(data);

      if ((response.statusCode == 200 || response.statusCode == 201) ||
          data['status'] == 'success') {
        setState(() => isFavorite = true);
        await saveFavoriteStatus(true);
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
    // TODO: implement initState
    super.initState();
    loadFavoriteStatus();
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
              child: IconButton(
                onPressed: () async {
                  if (!isFavorite) {
                    await sendData();
                  } else {
                    setState(() => isFavorite = false);
                    await saveFavoriteStatus(false);
                  }
                },
                icon: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_outline,
                  color: isFavorite ? Colors.red : Colors.grey,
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
              // Text(eventDetails[0]['name']),
              Text(
                // 'VibeWave Concert Series:\nExperience the Rhythm',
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
                // trimLength: 120, // Keeps text natural, prevents mid-word cut
                trimCollapsedText: '\nShow More',
                trimExpandedText: '\nShow Less',
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 15,
                  height: 1.4, // better readability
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
                    // Text(
                    //   widget.date.split(" ")[1],
                    //   style: const TextStyle(color: Colors.grey),
                    // ),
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

              AgendaSection(agendaList: widget.agendaList),
            ],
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
