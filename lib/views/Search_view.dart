import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wheather_app/Model/Weather_Model.dart';
import 'package:wheather_app/cubits/getWeatherCubit/get_weather_cubit.dart';
import 'package:wheather_app/sevices/Weather_Service.dart';

class Searchview extends StatelessWidget {
  const Searchview({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Search a City"),
        titleTextStyle: TextStyle(fontSize: 25, fontWeight: FontWeight.w500),
        // backgroundColor: Colors.orange,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: TextField(
            onSubmitted: (value) async {
              var Weathercubit = BlocProvider.of<GetWeatherCubit>(context);
              await Weathercubit.Getweather(cityname: value);
              Navigator.of(context).pop();
            },
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(vertical: 30),
              suffixIcon: Icon(Icons.search),
              labelText: "Search",
              hintText: "Enter City Name",
              // labelStyle: TextStyle( color: Colors.red),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  width: 1,
                  // color: Colors.red
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  width: 1,
                  //  color: Colors.red
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
