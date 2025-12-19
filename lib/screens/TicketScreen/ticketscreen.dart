import 'package:eventup/screens/TicketScreen/qr.dart';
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
      body: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const TicketQRScreen()),
          );
        },
        child: Text("Navigate to Qr code"),
      ),
    );
  }
}
