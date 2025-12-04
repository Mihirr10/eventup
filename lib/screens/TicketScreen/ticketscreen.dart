import 'package:flutter/material.dart';

class Ticketscreen extends StatefulWidget {
  const Ticketscreen({super.key});

  @override
  State<Ticketscreen> createState() => _TicketscreenState();
}

class _TicketscreenState extends State<Ticketscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Tickets'),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: Center(child: Text('Welcome to ticket screen')),
    );
  }
}
