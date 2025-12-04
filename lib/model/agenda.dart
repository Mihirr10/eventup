import 'package:eventup/repository/apiservices.dart';

class Agenda {
  final int id;
  final String agenda;
  final String img;
  final String startTime;
  final String endTime;

  Agenda({
    required this.id,
    required this.agenda,
    required this.img,
    required this.startTime,
    required this.endTime,
  });

  factory Agenda.fromJson(Map<String, dynamic> json) {
    return Agenda(
      id: json['id'],
      agenda: json['agenda'],
      img: json['img'] ?? '',
      startTime: json['s_time'],
      endTime: json['e_time'],
    );
  }

  String get imageUrl => '${Apiservices.imageurl}/storage/$img';
}
