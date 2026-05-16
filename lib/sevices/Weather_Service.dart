import 'package:dio/dio.dart';
import 'package:wheather_app/Model/Weather_Model.dart';

class WeatherService {
  Dio dio;
  final String baseurl = "https://api.weatherapi.com/v1";
  final String apikey = "e0cd6e2c0c9f4bf5a6e140148260405";
  WeatherService(this.dio);
  Future<WeatherModel> getcurrentweather({required String Cityname}) async {
    try {
      Response response = await dio.get(
        "$baseurl/forecast.json?key=$apikey&q=$Cityname&days=1",
      );
      WeatherModel weatherModel = WeatherModel.fromjson(response.data);
      return weatherModel;
    } on DioException catch (e) {
      String ErrorMessage =
          e.response?.data["error"]["text"] ??
          "there are an error try again later";
      throw Exception(ErrorMessage);
    }
  }
}
