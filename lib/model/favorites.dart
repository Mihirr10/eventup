import 'favoriteevent.dart';

class Favorites {
  final int favoriteId;
  final String date;
  final List<FavoriteEvent> favoriteEvents;

  Favorites({
    required this.favoriteId,
    required this.favoriteEvents,
    required this.date,
  });

  factory Favorites.fromJson(Map<String, dynamic> json) {
    var favList = <FavoriteEvent>[];
    if (json['favorite'] != null) {
      favList = (json['favorite'] as List)
          .map((item) => FavoriteEvent.fromJson(item, json['id']))
          .toList();
    }

    String dateOnly = json['created_at'].toString().split('T')[0];
    return Favorites(
      favoriteId: json['id'],
      date: dateOnly,
      favoriteEvents: favList,
    );
  }
}
