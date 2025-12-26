import 'package:eventup/screens/EventDetailsScreen/event_details_screen.dart';
import 'package:eventup/screens/HomeScreen/event_controller.dart';
import 'package:eventup/utils/dateutils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  final controller = Get.put(EventController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Favorites'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.groupedFavorites.isEmpty) {
          return const Center(
            child: Text(
              'No favorites added',
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: () => controller.fetchFavorites(),
          child: ListView.builder(
            itemCount: controller.groupedFavorites.length,
            itemBuilder: (context, index) {
              final favoriteGroup = controller.groupedFavorites[index];
              final events = favoriteGroup.favoriteEvents;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      DateUtilsHelper.formatDateDMY(favoriteGroup.date),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  ...events.asMap().entries.map((entry) {
                    // final eventIndex = entry.key;
                    final event = entry.value;

                    // final dismissibleKey = event.favoriteId != 0
                    //     ? ValueKey('fav_${event.favoriteId}')
                    //     : ValueKey('fav_${favoriteGroup.date}_$eventIndex');

                    return InkWell(
                      onTap: () {
                        Get.to(
                          () => Eventdetails(
                            event.description,
                            event.imageUrl,
                            event.eventName,
                            event.date,
                            event.location,
                            event.id,
                            event.price,
                            event.agendaList,
                          ),
                        );
                        // Get.to(() => Eventdetails(eventId: event.id));
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Stack(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10),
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
                                    borderRadius: BorderRadius.circular(8),
                                    child: CachedNetworkImage(
                                      imageUrl: event.imageUrl,
                                      width: 80,
                                      height: 120,
                                      fit: BoxFit.cover,
                                      placeholder: (_, __) => const SizedBox(
                                        width: 80,
                                        height: 120,
                                        child: Center(
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                          ),
                                        ),
                                      ),
                                      errorWidget: (_, __, ___) => Container(
                                        width: 80,
                                        height: 120,
                                        color: Colors.grey[200],
                                        child: const Icon(
                                          Icons.image_not_supported,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          event.eventName,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          event.location,
                                          style: const TextStyle(
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            Positioned(
                              top: 8,
                              right: 8,
                              child: InkWell(
                                onTap: () async {
                                  final bool? confirm = await showDialog<bool>(
                                    context: context,
                                    builder: (_) => AlertDialog(
                                      title: const Text("Remove Favorite"),
                                      content: const Text(
                                        "Do you want to remove this event from favorites?",
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () =>
                                              Navigator.pop(context, false),
                                          child: const Text("Cancel"),
                                        ),
                                        TextButton(
                                          onPressed: () =>
                                              Navigator.pop(context, true),
                                          child: const Text("Remove"),
                                        ),
                                      ],
                                    ),
                                  );

                                  if (confirm != true) return;

                                  final success = await controller
                                      .deleteFavorite(event.favoriteId);

                                  if (success) {
                                    Get.snackbar(
                                      "Removed",
                                      "Event removed from favorites",
                                      snackPosition: SnackPosition.BOTTOM,
                                      backgroundColor: Colors.green,
                                      colorText: Colors.white,
                                      margin: const EdgeInsets.fromLTRB(
                                        16,
                                        0,
                                        16,
                                        80,
                                      ),
                                    );
                                  } else {
                                    Get.snackbar(
                                      "Error",
                                      "Failed to remove event",
                                      snackPosition: SnackPosition.BOTTOM,
                                      backgroundColor: Colors.red,
                                      colorText: Colors.white,
                                      margin: const EdgeInsets.fromLTRB(
                                        16,
                                        0,
                                        16,
                                        80,
                                      ),
                                    );
                                  }
                                },
                                child: const Icon(
                                  Icons.favorite,
                                  color: Colors.red,
                                  size: 26,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ],
              );
            },
          ),
        );
      }),
    );
  }
}
