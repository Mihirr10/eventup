import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class TicketQRScreen extends StatelessWidget {
  const TicketQRScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Normally comes from backend
    final String ticketData = '''
{
  "ticketId": "TKT123456",
  "eventId": "EVT2025",
  "userId": "USR001"
}
''';

    return Scaffold(
      appBar: AppBar(title: const Text("My Ticket")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Show this QR at entry",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            QrImageView(data: ticketData, version: QrVersions.auto, size: 220),
            const SizedBox(height: 20),
            const Text("Ticket ID: TKT123456", style: TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
