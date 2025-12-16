import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';

class Detailorder extends StatefulWidget {
  final String eventname;
  final String imageurl;
  final int price;
  const Detailorder(this.eventname, this.imageurl, this.price, {super.key});

  @override
  State<Detailorder> createState() => _DetailorderState();
}

class _DetailorderState extends State<Detailorder> {
  final int fees = 50;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Detail Order'),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.transparent, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: Color.fromARGB(24, 24, 6, 6),
                    blurRadius: 24,
                    offset: Offset(0, 12),
                  ),
                ],
              ),

              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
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
                ],
              ),
            ),

            const SizedBox(height: 15),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'Order summary',
                style: TextStyle(fontWeight: FontWeight.w500, fontSize: 20),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(width: 1, color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Text(
                              '1x Premium price',
                              style: TextStyle(color: Colors.grey),
                            ),
                            const Spacer(),
                            Text(
                              '${widget.price}',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Text(
                              'Subtotal',
                              style: TextStyle(color: Colors.grey),
                            ),
                            const Spacer(),
                            Text(
                              '${widget.price}',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Text('Fees', style: TextStyle(color: Colors.grey)),
                            const Spacer(),
                            Text('$fees', style: TextStyle(color: Colors.grey)),
                          ],
                        ),
                      ),

                      DottedLine(
                        dashGapLength: 3,
                        lineThickness: 2,
                        dashColor: Colors.grey.shade300,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 16.0,
                              ),
                              child: Text(
                                'Total',
                                style: TextStyle(color: Colors.grey),
                              ),
                            ),
                            const Spacer(),
                            Text(
                              '${widget.price + fees}',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
