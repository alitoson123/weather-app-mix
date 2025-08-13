import 'package:e_commerce_app/Core/Navigate/navigate.dart';
import 'package:e_commerce_app/Features/Home/View_model/Weather_cubit/weather_cubit.dart';
import 'package:e_commerce_app/Features/Home/View_model/Weather_cubit/weather_cubit_states.dart';
import 'package:e_commerce_app/Features/No_weather/Views/no_weather.dart';
import 'package:e_commerce_app/Features/Weather_info/weather_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:e_commerce_app/Core/Services/auth_service.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        //  backgroundColor: Colors.blue,
        actions: [
          IconButton(
              onPressed: () {
                GoRouter.of(context).push(Navigate.KSearchPage);
              },
              icon: Icon(Icons.search)),
          IconButton(
              onPressed: () async {
                await AuthService.clearAuthData();
                if (context.mounted) {
                  GoRouter.of(context).go(Navigate.KSplashPage);
                }
              },
              icon: Icon(Icons.logout)),
        ],
        title: Text(
          'Weather App',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: BlocBuilder<WeatherCubit, weatherStates>(
        builder: (context, state) {
          if (state is weatherInitialState) {
            return NoWeather();
          } else if (state is weatherLoadingState) {
            return Center(child: CircularProgressIndicator());
          } else if (state is weatherSuccessState) {
            return WeatherInfo();
          } else {
            return Center(child: Text('There was an error'));
          }
        },
      ),
    );
  }
}

