import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class QRScannerScreen extends StatefulWidget {
  const QRScannerScreen({super.key});

  @override
  State<QRScannerScreen> createState() => _QRScannerScreenState();
}

class _QRScannerScreenState extends State<QRScannerScreen> {
  String? scannedData;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Scan Ticket")),
      body: Column(
        children: [
          Expanded(
            flex: 3,
            child: MobileScanner(
              onDetect: (barcode) {
                final String? code = barcode.barcodes.first.rawValue;

                if (code != null) {
                  setState(() {
                    scannedData = code;
                  });
                }
              },
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              color: Colors.black12,
              child: scannedData == null
                  ? const Text(
                      "Scan a ticket QR",
                      style: TextStyle(fontSize: 16),
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Scanned Data:",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(scannedData!),
                        const SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: () {
                            // Here you call backend API
                            // validate ticket & mark entry
                          },
                          child: const Text("Validate Ticket"),
                        ),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
