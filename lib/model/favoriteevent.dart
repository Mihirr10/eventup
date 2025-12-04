import 'package:eventup/repository/apiservices.dart';

class FavoriteEvent {
  final int id;
  final int favoriteId;
  final String eventName;
  final String location;
  final String image;
  final int price;
  final String date;

  FavoriteEvent({
    required this.id,
    required this.favoriteId,
    required this.eventName,
    required this.image,
    required this.location,
    required this.price,
    required this.date,
  });

  factory FavoriteEvent.fromJson(Map<String, dynamic> json, int favoriteId) {
    return FavoriteEvent(
      id: json['id'],
      favoriteId: favoriteId,
      eventName: json['event_name'],
      image: json['image'] ?? '',
      location: json['location'] ?? 'Unknown',
      date: json['date'],
      price: json['price'] ?? 0,
    );
  }

  String get imageUrl => '${Apiservices.imageurl}/storage/$image';
}
