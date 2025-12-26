import 'package:eventup/screens/HomeScreen/event_controller.dart';
import 'package:eventup/model/event.dart';
import 'package:eventup/screens/HomeScreen/all_details_screen.dart';
import 'package:eventup/screens/EventDetailsScreen/event_details_screen.dart';
import 'package:eventup/screens/HomeScreen/filter_event_screen.dart';
import 'package:eventup/screens/NotificationScreen/notification_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final controller = Get.put(EventController());

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final cardWidth = size.width * 0.75;
    final cardHeight = size.height * 0.35;

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: _buildAppBar(),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final allEvents = controller.allevents;
        final filteredEvents = controller.filteredEvents;
        final whotofollowevent = allEvents.take(3).toList();

        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                _buildCategoryChips(),
                SectionHeader(
                  title: 'Upcoming Events',
                  onSeeAll: () => _goToAllDetails(),
                  selectedCategory: controller.selectedCategory.value,
                ),
                const SizedBox(height: 10),
                _buildUpcomingEvents(filteredEvents, cardWidth, cardHeight),
                SectionHeader(
                  title: 'Suggestion for You',
                  onSeeAll: () => _goToAllDetails(),
                  selectedCategory: controller.selectedCategory.value,
                ),
                _buildSuggestionList(allEvents),
                const SizedBox(height: 10),
                SectionHeader(
                  title: 'Who to follow',
                  onSeeAll: () => _goToAllDetails(),
                  selectedCategory: controller.selectedCategory.value,
                ),
                _buildWhoToFollow(whotofollowevent, cardWidth, cardHeight),
              ],
            ),
          ),
        );
      }),
    );
  }

  void _goToAllDetails() {
    Get.to(() => Alldetails());
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.grey.shade50,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      scrolledUnderElevation: 0,
      title: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              SizedBox(width: 30),
              Text(
                'Find events near',
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
              Text(
                'Rajkot, Gujarat',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const Spacer(),

          Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(11),
            ),
            child: IconButton(
              onPressed: () {
                Get.to(Filterscreen());
              },
              icon: Icon(Icons.search, size: 26),
            ),
          ),
          const SizedBox(width: 10),

          Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(11),
            ),
            child: IconButton(
              onPressed: () {
                Get.to(Notificationscreen());
              },
              icon: Icon(Icons.notification_add, size: 26),
            ),
          ),
        ],
      ),
    );
  }

  SizedBox _buildCategoryChips() {
    return SizedBox(
      height: 60,
      child: Obx(() {
        final categories = controller.getAllCategories();
        return ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: categories.length,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          itemBuilder: (context, index) => GestureDetector(
            onTap: () => controller.filterByCategory(categories[index]),
            child: CategoryChip(
              label: categories[index],
              isSelected:
                  controller.selectedCategory.value == categories[index],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildUpcomingEvents(
    List<Event> filteredEvents,
    double width,
    double height,
  ) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 400),
      child: filteredEvents.isNotEmpty
          ? SizedBox(
              key: ValueKey(controller.selectedCategory.value),
              height: height,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: filteredEvents.length,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemBuilder: (context, index) {
                  return EventCard(
                    event: filteredEvents[index],
                    width: width,
                    height: height,
                  );
                },
              ),
            )
          : Center(
              child: Text(
                'No events found in ${controller.selectedCategory.value}',
                style: const TextStyle(color: Colors.grey, fontSize: 16),
              ),
            ),
    );
  }

  Widget _buildSuggestionList(List<Event> allEvents) {
    final suggested = allEvents.take(2).toList();
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: suggested.length,
      itemBuilder: (context, index) {
        final event = suggested[index];
        return _suggestionCard(event);
      },
    );
  }

  Widget _buildWhoToFollow(List<Event> events, double width, double height) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 400),
      child: SizedBox(
        height: height,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: events.length,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          itemBuilder: (context, index) {
            return EventCard(
              event: events[index],
              width: width,
              height: height,
            );
          },
        ),
      ),
    );
  }

  Widget _suggestionCard(Event event) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade200,
              blurRadius: 4,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: CachedNetworkImage(
                imageUrl: event.imageUrl,
                width: 80,
                height: 110,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(child: _suggestionInfo(event)),
          ],
        ),
      ),
    );
  }

  Widget _suggestionInfo(Event event) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              Icons.calendar_today_outlined,
              size: 14,
              color: Colors.grey,
            ),
            const SizedBox(width: 4),
            Text(event.date, style: const TextStyle(color: Colors.grey)),
            const SizedBox(width: 8),
            const Icon(
              Icons.location_on_outlined,
              size: 14,
              color: Colors.grey,
            ),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                event.location,
                style: const TextStyle(color: Colors.grey),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          event.eventName,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
        const SizedBox(height: 6),
        _priceContainer(event.price),
      ],
    );
  }

  Widget _priceContainer(dynamic price) {
    return Container(
      height: 35,
      width: double.infinity,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 233, 228, 245),
        borderRadius: BorderRadius.circular(11),
      ),
      child: Text(
        '$price',
        style: const TextStyle(color: Color.fromARGB(255, 124, 75, 214)),
      ),
    );
  }
}

class CategoryChip extends StatelessWidget {
  final String label;
  final bool isSelected;

  const CategoryChip({
    super.key,
    required this.label,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: isSelected
            ? const Color.fromARGB(255, 124, 91, 216)
            : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(8),
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: Colors.blue.shade100,
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ]
            : [],
      ),
      child: Center(
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black87,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback onSeeAll;
  final String selectedCategory;

  const SectionHeader({
    super.key,
    required this.title,
    required this.onSeeAll,
    required this.selectedCategory,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          TextButton(
            onPressed: onSeeAll,
            child: Text(
              'See All ',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

class EventCard extends StatelessWidget {
  final Event event;
  final double width;
  final double height;

  const EventCard({
    super.key,
    required this.event,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: InkWell(
        onTap: () => Get.to(
          () => Eventdetails(
            event.description,
            event.imageUrl,
            event.eventName,
            event.date,
            event.location,
            event.eventId,
            event.price,
            event.agendaList,
          ),
        ),
        child: SizedBox(
          width: width,
          child: Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: CachedNetworkImage(
                  imageUrl: event.imageUrl,
                  width: width,
                  height: height,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => const Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                  errorWidget: (context, url, error) =>
                      const Icon(Icons.broken_image),
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Column(
                    children: [
                      Text(
                        event.date.split(" ")[0],
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        event.date.split(" ")[1],
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  height: 100,
                  decoration: const BoxDecoration(
                    color: Color.fromRGBO(255, 255, 255, 0.95),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(12),
                      bottomRight: Radius.circular(12),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 12,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          event.eventName,
                          maxLines: 2,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Text(
                              event.location,
                              style: const TextStyle(color: Colors.grey),
                            ),
                            const Spacer(),
                            Container(
                              height: 30,
                              width: 100,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 233, 228, 245),
                                borderRadius: BorderRadius.circular(7),
                              ),
                              child: Text(
                                '₹${event.price}',
                                style: const TextStyle(
                                  color: Color.fromARGB(255, 124, 75, 214),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
