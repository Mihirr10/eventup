import 'package:eventup/screens/EventDetailsScreen/ticket_booking_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SwipeToPayButton extends StatefulWidget {
  final String eventname;
  final String imageurl;
  final int price;
  final String date;
  final int eventId;
  const SwipeToPayButton(
    this.eventname,
    this.imageurl,
    this.price,
    this.date,
    this.eventId, {
    super.key,
  });

  @override
  State<SwipeToPayButton> createState() => _SwipeToPayButtonState();
}

class _SwipeToPayButtonState extends State<SwipeToPayButton> {
  double dragX = 0;
  bool hideText = false;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxWidth = constraints.maxWidth - 40;

        return GestureDetector(
          onHorizontalDragStart: (_) {
            setState(() => hideText = true);
          },
          onHorizontalDragUpdate: (details) {
            setState(() {
              dragX += details.delta.dx;
              dragX = dragX.clamp(0, maxWidth);
            });
          },
          onHorizontalDragEnd: (details) {
            if (details.primaryVelocity != null &&
                details.primaryVelocity! > 0) {
              Get.to(
                () => Paymentgatewayscreen(
                  eventname: widget.eventname,
                  imageurl: widget.imageurl,
                  date: widget.date,
                  eventId: widget.eventId,
                ),
              );
            }

            setState(() {
              dragX = 0;
              hideText = false;
            });
          },
          child: Material(
            color: const Color(0xFF6656C0),
            borderRadius: BorderRadius.circular(8),
            elevation: 3,
            child: SizedBox(
              height: 52,
              width: double.infinity,
              child: Stack(
                alignment: Alignment.centerLeft,
                children: [
                  if (!hideText)
                    const Center(
                      child: Text(
                        "Swipe to Pay",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                  Positioned(
                    left: 16 + dragX,
                    child: const Icon(
                      Icons.double_arrow,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
