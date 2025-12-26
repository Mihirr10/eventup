import 'dart:convert';
import 'package:eventup/screens/EventDetailsScreen/ticket_booking_controller.dart';
import 'package:eventup/services/apiservices.dart';
import 'package:eventup/screens/EventDetailsScreen/ticket_booking_info_screen.dart';
import 'package:flutter/material.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class Paymentgatewayscreen extends StatefulWidget {
  final String eventname;
  final String imageurl;
  final String date;
  final int eventId;

  const Paymentgatewayscreen({
    super.key,
    required this.eventname,
    required this.imageurl,
    required this.date,
    required this.eventId,
  });

  @override
  State<Paymentgatewayscreen> createState() => _PaymentgatewayscreenState();
}

class _PaymentgatewayscreenState extends State<Paymentgatewayscreen> {
  final TicketBookingController controller = Get.put(TicketBookingController());

  int regularLeft = 0;
  int silverLeft = 0;
  int goldLeft = 0;

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchTicketData();
  }

  Future<void> fetchTicketData() async {
    try {
      final response = await http.get(Uri.parse(Apiservices.alltickets));
      final List list = jsonDecode(response.body);
      print(list);

      for (final item in list) {
        if (item['event_id'] == widget.eventId) {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setInt('selected_event_id', item['event_id']);
          regularLeft = item['regular'] ?? 0;
          silverLeft = item['silver'] ?? 0;
          goldLeft = item['gold'] ?? 0;

          controller.setPrices(
            regular: item['regular_price'] ?? 0,
            silver: item['silver_price'] ?? 0,
            gold: item['gold_price'] ?? 0,
          );
          break;
        }
      }
    } catch (e) {
      debugPrint('Ticket error: $e');
    }

    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('Get A Ticket'),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                children: [
                  Obx(
                    () => ticketCard(
                      title: 'Regular',
                      selected: controller.isRegularSelected.value,
                      onToggle: regularLeft > 0
                          ? controller.toggleRegular
                          : null,
                      left: regularLeft,
                      price: controller.regularTotal,
                      count: controller.regularPriceTicket.value,
                      onAdd: controller.regularPriceTicket.value < regularLeft
                          ? controller.incrementRegular
                          : null,
                      onRemove: controller.decrementRegular,
                    ),
                  ),

                  Obx(
                    () => ticketCard(
                      title: 'Silver',
                      selected: controller.isSilverSelected.value,
                      onToggle: silverLeft > 0 ? controller.toggleSilver : null,
                      left: silverLeft,
                      price: controller.silverTotal,
                      count: controller.silverPriceTicket.value,
                      onAdd: controller.silverPriceTicket.value < silverLeft
                          ? controller.incrementSilver
                          : null,
                      onRemove: controller.decrementSilver,
                    ),
                  ),

                  Obx(
                    () => ticketCard(
                      title: 'Gold',
                      selected: controller.isGoldSelected.value,
                      onToggle: goldLeft > 0 ? controller.toggleGold : null,
                      left: goldLeft,
                      price: controller.goldTotal,
                      count: controller.goldPriceTicket.value,
                      onAdd: controller.goldPriceTicket.value < goldLeft
                          ? controller.incrementGold
                          : null,
                      onRemove: controller.decrementGold,
                    ),
                  ),
                ],
              ),
            ),

      bottomNavigationBar: Obx(
        () => Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(color: Colors.white),
          child: Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '₹ ${controller.totalPrice}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (controller.ticketBreakdown.isNotEmpty)
                    Text(
                      controller.ticketBreakdown,
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                ],
              ),

              const Spacer(),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: controller.hasAnySelection
                      ? const Color(0xFF6656C0)
                      : Colors.grey.shade400,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                ),
                onPressed: controller.hasAnySelection
                    ? () {
                        Get.to(
                          () => Contactinformationscreen(
                            widget.eventname,
                            widget.imageurl,
                            controller.totalPrice,
                            controller.ticketBreakdown,
                            controller.totalTickets,
                            widget.date,
                            controller.ticketBreakdown,
                          ),
                        );
                      }
                    : null,
                child: const Text(
                  'Continue',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget ticketCard({
    required String title,
    required bool selected,
    required VoidCallback? onToggle,
    required int left,
    required int price,
    required int count,
    required VoidCallback? onAdd,
    required VoidCallback onRemove,
  }) {
    final bool soldOut = left == 0;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: InkWell(
        onTap: soldOut ? null : onToggle,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selected ? const Color(0xFF6656C0) : Colors.transparent,
              width: 2,
            ),
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(
                      selected
                          ? Icons.check_box
                          : Icons.check_box_outline_blank,
                      color: const Color(0xFF6656C0),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '$title Ticket',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const Spacer(),
                    Text(
                      soldOut ? 'Sold Out' : '$left left',
                      style: TextStyle(
                        color: soldOut ? Colors.red : Colors.green,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        widget.eventname,
                        style: const TextStyle(fontSize: 14),
                      ),
                    ),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        widget.imageurl,
                        height: 55,
                        width: 55,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              ),

              const Padding(padding: EdgeInsets.all(12), child: DottedLine()),

              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      '₹ $price',
                      style: const TextStyle(
                        color: Color(0xFF6656C0),
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: soldOut ? null : onRemove,
                    icon: const Icon(Icons.remove),
                  ),
                  Text(count.toString()),
                  IconButton(
                    onPressed: soldOut ? null : onAdd,
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
