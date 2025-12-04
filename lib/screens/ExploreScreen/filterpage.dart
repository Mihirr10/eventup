import 'package:flutter/material.dart';

class Filterpage extends StatefulWidget {
  const Filterpage({super.key});

  @override
  State<Filterpage> createState() => _FilterpageState();
}

class _FilterpageState extends State<Filterpage> {
  String? selectedDistance;
  String? selectedPrice;
  String? selectedEventType;
  final List<String> distances = [
    'Within 10 km ',
    'Within 20 km',
    'Within 30 km',
  ];

  final List<String> prices = ['\$10', '\$20', '\$30', '\$40', '\$50'];
  final List<String> eventTypes = [
    'Arts',
    'Career & Business',
    'Health & Wellness',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('filter', style: TextStyle(color: Colors.black)),
        centerTitle: true,
        backgroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.tune_outlined, color: Colors.grey),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Location',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                  fontSize: 20,
                ),
              ),

              const SizedBox(height: 10),

              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.grey.shade50,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: DropdownButton<String>(
                    hint: const Text('Location'),
                    isExpanded: true,
                    underline: const SizedBox(),
                    icon: Icon(Icons.keyboard_arrow_down, color: Colors.grey),
                    value: selectedDistance,
                    dropdownColor: Colors.white,
                    style: TextStyle(color: Colors.black, fontSize: 16),
                    items: distances.map((String location) {
                      return DropdownMenuItem<String>(
                        value: location,
                        child: Text(location),
                      );
                    }).toList(),
                    onChanged: (String? newvalue) {
                      setState(() {
                        selectedDistance = newvalue;
                      });
                    },
                  ),
                ),
              ),

              const SizedBox(height: 15),

              Text(
                'Dates',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                  fontSize: 20,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                'Price',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                  fontSize: 20,
                ),
              ),
              const SizedBox(height: 10),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.grey.shade50,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: DropdownButton<String>(
                    hint: const Text('Price'),
                    isExpanded: true,
                    underline: const SizedBox(),
                    icon: Icon(Icons.keyboard_arrow_down, color: Colors.grey),
                    value: selectedPrice,
                    dropdownColor: Colors.white,
                    style: TextStyle(color: Colors.black, fontSize: 16),
                    items: prices.map((String price) {
                      return DropdownMenuItem<String>(
                        value: price,
                        child: Text(price),
                      );
                    }).toList(),
                    onChanged: (String? newvalue) {
                      setState(() {
                        selectedPrice = newvalue;
                      });
                    },
                  ),
                ),
              ),

              const SizedBox(height: 10),

              Text(
                'Event type',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                  fontSize: 20,
                ),
              ),

              const SizedBox(height: 10),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.grey.shade50,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: DropdownButton<String>(
                    hint: const Text('All types'),
                    isExpanded: true,
                    underline: const SizedBox(),
                    icon: Icon(Icons.keyboard_arrow_down, color: Colors.grey),
                    value: selectedEventType,
                    dropdownColor: Colors.white,
                    style: TextStyle(color: Colors.black, fontSize: 16),
                    items: eventTypes.map((String eventtype) {
                      return DropdownMenuItem<String>(
                        value: eventtype,
                        child: Text(eventtype),
                      );
                    }).toList(),
                    onChanged: (String? newvalue) {
                      setState(() {
                        selectedEventType = newvalue;
                      });
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
