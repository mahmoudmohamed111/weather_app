import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wheather_app/Model/Weather_Model.dart';
import 'package:wheather_app/cubits/getWeatherCubit/getweather_states.dart';
import 'package:wheather_app/sevices/Weather_Service.dart';

class GetWeatherCubit extends Cubit<WeatherState> {
  GetWeatherCubit() : super(NoweatherState());
  WeatherModel? weatherModel;

  Getweather({required String cityname}) async {
    try {
      WeatherModel weatherModel = await WeatherService(
        Dio(),
      ).getcurrentweather(Cityname: cityname);
      emit(WeatherLoadedSuccefullyState(weatherModel: weatherModel));
    } catch (e) {
      emit(WeatherFailureState());
    }
  }
}
