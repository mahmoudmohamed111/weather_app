import 'package:dio/dio.dart';

class WeatherModel {
  String City_name;
  DateTime date;
  String image;
  double maxtemp;
  double mintemp;
  double avg;
  String condition;
  WeatherModel({
    required this.City_name,
    required this.date,
    required this.image,
    required this.maxtemp,
    required this.mintemp,
    required this.avg,
    required this.condition,
  });
  factory WeatherModel.fromjson(json) {
    return WeatherModel(
      City_name: json["location"]["name"],
      date: DateTime.parse(json["current"]["last_updated"]),
      image: json["forecast"]["forecastday"][0]["day"]["condition"]["icon"],
      maxtemp: json["forecast"]["forecastday"][0]["day"]["maxtemp_c"],
      mintemp: json["forecast"]["forecastday"][0]["day"]["mintemp_c"],
      avg: json["forecast"]["forecastday"][0]["day"]["avgtemp_c"],
      condition: json["forecast"]["forecastday"][0]["day"]["condition"]["text"],
    );
  }
}
