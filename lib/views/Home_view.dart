import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wheather_app/Widgets/Weather_body.dart';
import 'package:wheather_app/Widgets/noWeather_body.dart';
import 'package:wheather_app/cubits/getWeatherCubit/get_weather_cubit.dart';
import 'package:wheather_app/cubits/getWeatherCubit/getweather_states.dart';
import 'package:wheather_app/views/Search_view.dart';

class Homeview extends StatelessWidget {
  const Homeview({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Weather App"),
        titleTextStyle: TextStyle(color: Colors.white, fontSize: 25),
        //  backgroundColor: Colors.blue,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: IconButton(
              iconSize: 28,
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) {
                      return Searchview();
                    },
                  ),
                );
              },
              icon: Icon(Icons.search, color: Colors.white),
            ),
          ),
        ],
      ),
      body: BlocBuilder<GetWeatherCubit, WeatherState>(
        builder: (context, state) {
          if (state is NoweatherState) {
            return No_weather_info();
          } else if (state is WeatherLoadedSuccefullyState) {
            return Wheather_with_info(weatherModel: state.weatherModel!);
          } else {
            return Text("oops there is an error");
          }
        },
      ),
    );
  }
}
