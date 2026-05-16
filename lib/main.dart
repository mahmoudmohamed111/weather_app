import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wheather_app/Model/Weather_Model.dart';
import 'package:wheather_app/cubits/getWeatherCubit/get_weather_cubit.dart';
import 'package:wheather_app/cubits/getWeatherCubit/getweather_states.dart';
import 'package:wheather_app/views/Home_view.dart';

main() async {
  runApp(Weather_app());
}

class Weather_app extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetWeatherCubit(),
      child: Builder(
        builder: (context) => BlocBuilder<GetWeatherCubit, WeatherState>(
          builder: (context, state) {
            return MaterialApp(
              theme: ThemeData(
                useMaterial3: false,
                primarySwatch: getThemeColor(
                  BlocProvider.of<GetWeatherCubit>(
                        context,
                      ).weatherModel?.condition ??
                      "Sunny",
                ),
              ),
              home: Homeview(),
              debugShowCheckedModeBanner: false,
            );
          },
        ),
      ),
    );
  }
}

MaterialColor getThemeColor(String condition) {

  if (condition == "Sunny" || condition == "Clear") {
    return Colors.amber;
  } else if (condition == "Partly cloudy") {
    return Colors.blueGrey;
  } else if (condition == "Cloudy") {
    return Colors.grey;
  } else if (condition == "Overcast") {
    return Colors.blueGrey;
  } else if (condition == "Mist" ||
      condition == "Fog" ||
      condition == "Freezing fog") {
    return Colors.grey;
  } else if (condition == "Patchy rain possible" ||
      condition == "Patchy light drizzle" ||
      condition == "Light drizzle" ||
      condition == "Patchy light rain" ||
      condition == "Light rain" ||
      condition == "Light rain shower") {
    return Colors.lightBlue;
  } else if (condition == "Moderate rain at times" ||
      condition == "Moderate rain" ||
      condition == "Moderate or heavy rain shower" ||
      condition == "Light freezing rain") {
    return Colors.blue;
  } else if (condition == "Heavy rain at times" ||
      condition == "Heavy rain" ||
      condition == "Torrential rain shower") {
    return Colors.indigo;
  } else if (condition == "Patchy freezing drizzle possible" ||
      condition == "Freezing drizzle" ||
      condition == "Heavy freezing drizzle" ||
      condition == "Moderate or heavy freezing rain") {
    return Colors.cyan;
  } else if (condition == "Patchy sleet possible" ||
      condition == "Light sleet" ||
      condition == "Moderate or heavy sleet" ||
      condition == "Light sleet showers" ||
      condition == "Moderate or heavy sleet showers" ||
      condition == "Ice pellets" ||
      condition == "Light showers of ice pellets" ||
      condition == "Moderate or heavy showers of ice pellets") {
    return Colors.teal;
  } else if (condition == "Patchy snow possible" ||
      condition == "Patchy light snow" ||
      condition == "Light snow" ||
      condition == "Light snow showers") {
    return Colors.lightBlue;
  } else if (condition == "Blowing snow" ||
      condition == "Patchy moderate snow" ||
      condition == "Moderate snow" ||
      condition == "Patchy heavy snow" ||
      condition == "Heavy snow" ||
      condition == "Blizzard" ||
      condition == "Moderate or heavy snow showers") {
    return Colors.indigo;
  } else if (condition == "Thundery outbreaks possible" ||
      condition == "Patchy light rain with thunder" ||
      condition == "Moderate or heavy rain with thunder" ||
      condition == "Patchy light snow with thunder" ||
      condition == "Moderate or heavy snow with thunder") {
    return Colors.deepPurple;
  } else {
    return Colors.blueGrey;
  }
}
