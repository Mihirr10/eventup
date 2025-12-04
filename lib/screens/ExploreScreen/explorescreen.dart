import 'package:eventup/screens/ExploreScreen/explorecontroller.dart';
import 'package:eventup/screens/MoreScreen/datepicker.dart';
import 'package:eventup/screens/ExploreScreen/filterpage.dart';
import 'package:eventup/widget/category_chip.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Explorescreen extends StatelessWidget {
  Explorescreen({super.key});

  final ExploreController controller = Get.put(ExploreController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: const Text('Explore'),
        centerTitle: true,
        backgroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () {
              Get.to(Filterpage());
            },
            icon: const Icon(Icons.tune_rounded),
            color: Colors.grey,
          ),

          IconButton(
            onPressed: () {
              Get.to(DatePickerExample());
            },
            icon: const Icon(Icons.calendar_month),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                fillColor: Colors.grey.shade50,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                hintText: 'Search...',
                hintStyle: const TextStyle(fontSize: 18),
              ),
            ),

            const SizedBox(height: 20),

            Obx(() {
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: controller.categories.map((category) {
                    return CategoryChip(
                      name: category.name,
                      icon: category.icon,
                      isSelected:
                          controller.selectedCategory.value == category.name,
                      onTap: () {
                        controller.selectCategory(category.name);
                      },
                    );
                  }).toList(),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
