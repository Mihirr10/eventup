import 'package:eventup/screens/ExploreScreen/explore_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:eventup/widget/event_card.dart';
import 'package:eventup/widget/category_chip.dart';

class ExploreScreen extends StatelessWidget {
  ExploreScreen({super.key});

  final controller = Get.put(ExploreController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('Explore'),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0.5,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCategoryList(),
          const SizedBox(height: 16),
          _buildEventGrid(),
        ],
      ),
    );
  }

  Widget _buildCategoryList() {
    return SizedBox(
      height: 50,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: controller.categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (_, index) {
          final category = controller.categories[index];
          return Obx(() {
            final isSelected = controller.selectedCategory.value == category;
            return CategoryChipEvent(
              title: category,
              isSelected: isSelected,
              onTap: () => controller.selectCategory(category),
            );
          });
        },
      ),
    );
  }

  Widget _buildEventGrid() {
    return Expanded(
      child: Obx(() {
        final events = controller.filteredEvents;

        if (events.isEmpty) {
          return const Center(child: Text("No events found in this category"));
        }

        return GridView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: events.length,
          physics: const BouncingScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: 0.65,
          ),
          itemBuilder: (_, index) {
            return EventCardEvent(event: events[index]);
          },
        );
      }),
    );
  }
}
