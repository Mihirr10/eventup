import 'package:eventup/model/explore_event.dart';
import 'package:get/get.dart';

class ExploreController extends GetxController {
  final selectedCategory = 'All'.obs;

  final categories = <String>[
    'All',
    'Business',
    'Technology',
    'Music',
    'Culture',
    'Sports',
  ].obs;

  final allEvents = <ExploreEvent>[
    ExploreEvent(
      id: 1,
      title: 'Business Growth Summit',
      category: 'Business',
      location: 'Rajkot',
      date: '23 Nov 2025',
      image: 'https://images.unsplash.com/photo-1504384308090-c894fdcc538d',
      price: 1300,
    ),
    ExploreEvent(
      id: 2,
      title: 'Startup Networking',
      category: 'Business',
      location: 'Ahmedabad',
      date: '25 Nov 2025',
      image: 'https://images.unsplash.com/photo-1521737604893-d14cc237f11d',
      price: 1500,
    ),
    ExploreEvent(
      id: 3,
      title: 'Tech Conference 2025',
      category: 'Technology',
      location: 'Bangalore',
      date: '28 Nov 2025',
      image: 'https://images.unsplash.com/photo-1518770660439-4636190af475',
      price: 1800,
    ),
    ExploreEvent(
      id: 4,
      title: 'AI & Future Tech',
      category: 'Technology',
      location: 'Pune',
      date: '30 Nov 2025',
      image: 'https://images.unsplash.com/photo-1519389950473-47ba0277781c',
      price: 2000,
    ),
    ExploreEvent(
      id: 5,
      title: 'Live Music Night',
      category: 'Music',
      location: 'Mumbai',
      date: '20 Nov 2025',
      image: 'https://images.unsplash.com/photo-1507874457470-272b3c8d8ee2',
      price: 999,
    ),
    ExploreEvent(
      id: 6,
      title: 'Cultural Fest',
      category: 'Culture',
      location: 'Jaipur',
      date: '5 Dec 2025',
      image: 'https://images.unsplash.com/photo-1528605248644-14dd04022da1',
      price: 799,
    ),
  ];

  final filteredEvents = <ExploreEvent>[].obs;

  @override
  void onInit() {
    super.onInit();
    filteredEvents.assignAll(allEvents);
  }

  void selectCategory(String category) {
    selectedCategory.value = category;

    if (category == 'All') {
      filteredEvents.assignAll(allEvents);
    } else {
      filteredEvents.assignAll(allEvents.where((e) => e.category == category));
    }
  }
}
