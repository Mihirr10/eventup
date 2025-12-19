import 'package:eventup/screens/EventDetailsScreen/contactinformationscreen.dart';
import 'package:eventup/screens/EventDetailsScreen/countercontroller.dart';
import 'package:flutter/material.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:get/get.dart';

class Paymentgatewayscreen extends StatefulWidget {
  final String eventname;
  final String imageurl;
  final int price;
  final String date;

  const Paymentgatewayscreen(
    this.eventname,
    this.imageurl,
    this.price,
    this.date, {
    super.key,
  });

  @override
  State<Paymentgatewayscreen> createState() => _PaymentgatewayscreenState();
}

class _PaymentgatewayscreenState extends State<Paymentgatewayscreen> {
  final controller = Get.put(Countercontroller());
  final String regularPrice = 'Regular Price';
  final String premiumPrice = 'Premium Price';

  int getTotalPrice() {
    if (controller.isPremiumSelected.value) {
      return (widget.price * controller.premiumPriceTicket.value) + 1000;
    }
    if (controller.isRegularSelected.value) {
      return widget.price * controller.regularPriceTicket.value;
    }
    return 0;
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

      body: SingleChildScrollView(
        child: Column(
          children: [
            Obx(
              () => _ticketCard(
                title: premiumPrice,
                selected: controller.isPremiumSelected.value,
                onTap: controller.selectPremium,
                count: controller.premiumPriceTicket.value,
                price:
                    (widget.price * controller.premiumPriceTicket.value) + 1000,
                onAdd: controller.isPremiumSelected.value
                    ? controller.incrementPremium
                    : null,
                onRemove: controller.isPremiumSelected.value
                    ? controller.decrementPremium
                    : null,
              ),
            ),

            Obx(
              () => _ticketCard(
                title: regularPrice,
                selected: controller.isRegularSelected.value,
                onTap: controller.selectRegular,
                count: controller.regularPriceTicket.value,
                price: widget.price * controller.regularPriceTicket.value,
                onAdd: controller.isRegularSelected.value
                    ? controller.incrementRegular
                    : null,
                onRemove: controller.isRegularSelected.value
                    ? controller.decrementRegular
                    : null,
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
              Text(
                '₹ ${getTotalPrice()}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const Spacer(),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6656C0),
                  disabledBackgroundColor: Colors.grey,
                ),
                onPressed:
                    (controller.isPremiumSelected.value ||
                        controller.isRegularSelected.value)
                    ? () {
                        Get.to(
                          () => Contactinformationscreen(
                            widget.eventname,
                            widget.imageurl,
                            getTotalPrice(),
                            controller.selectedTicketTitle.value,
                            controller.totalTicket.value,
                            widget.date,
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

  Widget _ticketCard({
    required String title,
    required bool selected,
    required VoidCallback onTap,
    required int count,
    required int price,
    required VoidCallback? onAdd,
    required VoidCallback? onRemove,
  }) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: selected ? Colors.deepPurple.withAlpha(1) : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selected ? const Color(0xFF6656C0) : Colors.transparent,
              width: 2,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(
                      selected
                          ? Icons.radio_button_checked
                          : Icons.radio_button_off,
                      color: const Color(0xFF6656C0),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      title,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),

              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(widget.eventname),
                  ),
                  const Spacer(),
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(11),
                      child: Image.network(
                        widget.imageurl,
                        height: 60,
                        width: 60,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  '10 spots left',
                  style: TextStyle(color: Colors.grey),
                ),
              ),

              const SizedBox(height: 10),
              const Padding(
                padding: EdgeInsets.all(8),
                child: DottedLine(dashGapLength: 3, lineThickness: 2),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Text(
                      '₹ $price',
                      style: const TextStyle(
                        color: Color(0xFF6656C0),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: onRemove,
                      icon: const Icon(Icons.remove),
                    ),
                    Text(count.toString()),
                    IconButton(onPressed: onAdd, icon: const Icon(Icons.add)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
