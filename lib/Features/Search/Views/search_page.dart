import 'package:e_commerce_app/Features/Home/View_model/Weather_cubit/weather_cubit.dart';
import 'package:e_commerce_app/Features/Home/View_model/Weather_cubit/weather_cubit_states.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Search for a city',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: BlocListener<WeatherCubit, weatherStates>(
        listener: (context, state) {
          if (state is weatherSuccessState) {
            context.pop();
          } else if (state is weatherFailedState) {
            // Show error message
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Error: ${state.errMessage}'),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Center(
            child: TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                labelText: 'search',
                hintText: 'Enter the city name...',
                prefixIcon: Icon(Icons.search),
              ),
              onSubmitted: (value) async {
                if (value.trim().isNotEmpty) {
                  await BlocProvider.of<WeatherCubit>(context)
                      .weatherCubitMethod(cityName: value.trim());
                }
              },
            ),
          ),
        ),
      ),
    );
  }
}
