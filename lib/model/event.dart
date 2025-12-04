import 'package:eventup/model/agenda.dart';
import 'package:eventup/repository/apiservices.dart';

class Event {
  final int eventId;
  final String eventName;
  final String location;
  final String image;
  final int price;
  final String date;
  final String category;
  final String description;
  final List<Agenda> agendaList;

  Event({
    required this.eventId,
    required this.eventName,
    required this.location,
    required this.image,
    required this.price,
    required this.date,
    required this.category,
    required this.description,
    required this.agendaList,
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    List<Agenda> extractedAgenda = [];

    if (json['agenda'] != null) {
      extractedAgenda = (json['agenda'] as List)
          .map((item) => Agenda.fromJson(item))
          .toList();
    }

    return Event(
      eventId: json['id'],
      eventName: json['event_name'],
      location: json['location'] ?? '',
      image: json['image'] ?? '',
      price: json['price'],
      date: json['date'],
      category: json['categorie'],
      description: json['description'],
      agendaList: extractedAgenda,
    );
  }

  String get imageUrl => '${Apiservices.imageurl}/storage/$image';
}
