// import 'package:eventup/screens/EventDetailsScreen/ticket_booking_controller.dart';
import 'package:eventup/screens/TicketScreen/ticket_controller.dart';
import 'package:flutter/material.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:get/get.dart';

class Ticketscreen extends StatelessWidget {
  const Ticketscreen({super.key});

  @override
  Widget build(BuildContext context) {
    // final controller = Get.put(TicketBookingController());
    final ticketcontroller = Get.put(TicketBookController());
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('Tickets'),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      body: Obx(() {
        if (ticketcontroller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (ticketcontroller.tickets.isEmpty) {
          return const Center(child: Text('No tickets booked yet'));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: ticketcontroller.tickets.length,
          itemBuilder: (context, index) {
            final ticket = ticketcontroller.tickets[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _ticketCard(ticket, ticketcontroller),
            );
          },
        );
      }),
    );
  }

  Widget _ticketCard(
    Map<String, dynamic> ticket,
    TicketBookController controller,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          // ... [Your existing Top Section with Image and Event Name stays exactly here] ...
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.calendar_month_outlined,
                            size: 16,
                            color: Colors.grey,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            ticket['date'] ?? '',
                            style: const TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        ticket['eventName'] ?? '',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    ticket['image'] ?? '',
                    height: 80,
                    width: 70,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: DottedLine(
              dashLength: 6,
              dashGapLength: 4,
              lineThickness: 1.5,
            ),
          ),

          // Info Section
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Ticket Type",
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Regular x${ticket['regular'] ?? 0}, Silver x${ticket['silver'] ?? 0}, Gold x${ticket['gold'] ?? 0}",
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                _infoColumn(
                  "Quantity",
                  "${(ticket['regular'] ?? 0) + (ticket['silver'] ?? 0) + (ticket['gold'] ?? 0)}",
                ),
                const SizedBox(width: 20),
                _infoColumn("Price", "₹${ticket['totalPrice']}"),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => _showCancelDialog(ticket, controller),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red,
                  side: const BorderSide(color: Colors.red),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text("Cancel Ticket"),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoColumn(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  void _showCancelDialog(
    Map<String, dynamic> ticket,
    TicketBookController ticketcontroller,
  ) {
    Get.defaultDialog(
      title: "Cancel Ticket",
      middleText: "Are you sure you want to cancel this booking?",
      textConfirm: "Yes, Cancel",
      textCancel: "No",
      confirmTextColor: Colors.white,
      buttonColor: Colors.red,
      onConfirm: () {
        ticketcontroller.cancelTicket(ticket);
        Get.back();
      },
    );
  }
}
// class _TicketInfo extends StatelessWidget {
//   final String title;
//   final String value;

//   const _TicketInfo({required this.title, required this.value});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey)),
//         const SizedBox(height: 4),
//         Text(
//           value,
//           style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
//         ),
//       ],
//     );
//   }
// }
