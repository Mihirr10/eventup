import 'package:eventup/model/agenda.dart';
import 'package:eventup/services/apiservices.dart';

class FavoriteEvent {
  final int id;
  final int favoriteId;
  final String eventName;
  final String location;
  final String image;
  final int price;
  final String date;
  final String description;
  final List<Agenda> agendaList;
  FavoriteEvent({
    required this.id,
    required this.favoriteId,
    required this.eventName,
    required this.image,
    required this.location,
    required this.price,
    required this.date,
    required this.description,
    required this.agendaList,
  });

  factory FavoriteEvent.fromJson(Map<String, dynamic> json, int favoriteId) {
    List<Agenda> extractedAgenda = [];

    if (json['agenda'] != null) {
      extractedAgenda = (json['agenda'] as List)
          .map((item) => Agenda.fromJson(item))
          .toList();
    }

    return FavoriteEvent(
      id: json['id'],
      favoriteId: favoriteId,
      eventName: json['event_name'],
      image: json['image'] ?? '',
      location: json['location'] ?? 'Unknown',
      date: json['date'],
      price: json['price'] ?? 0,
      description: json['description'],
      agendaList: extractedAgenda,
    );
  }

  String get imageUrl => '${Apiservices.imageurl}/storage/$image';
}
