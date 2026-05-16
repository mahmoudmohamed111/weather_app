import 'package:wheather_app/Model/Weather_Model.dart';

class WeatherState {}

class NoweatherState extends WeatherState {}

class WeatherLoadedSuccefullyState extends WeatherState {
  WeatherModel? weatherModel;
  WeatherLoadedSuccefullyState({required this.weatherModel});
}

class WeatherFailureState extends WeatherState {}
