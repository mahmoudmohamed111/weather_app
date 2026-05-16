import 'package:flutter/material.dart';
import 'package:wheather_app/Model/Weather_Model.dart';
import 'package:wheather_app/main.dart';

class Wheather_with_info extends StatelessWidget {
  final WeatherModel weatherModel;
  const Wheather_with_info({super.key, required this.weatherModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            getThemeColor(weatherModel.condition)[500]!,
            getThemeColor(weatherModel.condition)[300]!,
            getThemeColor(weatherModel.condition)[50]!,
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            weatherModel.City_name,
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),
          Text(
            "updated at : ${weatherModel.date.hour} : ${weatherModel.date.minute}",
            style: TextStyle(fontSize: 20),
          ),
          SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Image(
                image: weatherModel.image.contains("https")
                    ? NetworkImage("${weatherModel.image}")
                    : NetworkImage("https:${weatherModel.image}"),
              ),
              Text(
                "${weatherModel.avg.round()}",
                style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
              ),
              Column(
                children: [
                  Text(
                    "Max Temp : ${weatherModel.maxtemp.round()}",
                    style: TextStyle(fontSize: 15),
                  ),
                  Text(
                    "Min Temp : ${weatherModel.mintemp.round()}",
                    style: TextStyle(fontSize: 15),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 30),
          Text(
            "${weatherModel.condition}",
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
