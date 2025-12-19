import 'package:flutter/material.dart';

class Eventcontainer extends StatefulWidget {
  const Eventcontainer({super.key});

  @override
  State<Eventcontainer> createState() => _EventcontainerState();
}

class _EventcontainerState extends State<Eventcontainer> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Column(
            children: [
              Icon(Icons.calendar_month_outlined),
              Text('March 29,2024', style: TextStyle(color: Colors.grey)),
              Text(
                'Self love stories:A Journaling Worlshop',
                style: TextStyle(color: Colors.black),
              ),
            ],
          ),
          Column(children: [Image.asset('assets/event.webp')]),
        ],
      ),
    );
  }
}
