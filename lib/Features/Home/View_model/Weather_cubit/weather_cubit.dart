import 'package:dio/dio.dart';
import 'package:e_commerce_app/Features/Home/View_model/Weather_cubit/weather_cubit_states.dart';
import 'package:e_commerce_app/Core/Models/service_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../Core/Services/service_func.dart';

class WeatherCubit extends Cubit<weatherStates> {
  WeatherCubit() : super(weatherInitialState());
  ServiceModel? serviceModelObject;
  Future<void> weatherCubitMethod({required String cityName}) async {
    print('WeatherCubit: Starting weather fetch for city: $cityName');
    emit(weatherLoadingState());
    try {
      serviceModelObject =
          await ServiceFunc(dio: Dio()).getWeather(cityName: cityName);
      print('WeatherCubit: Weather fetch successful for city: $cityName');
      emit(weatherSuccessState());
    } catch (e) {
      print(
          'WeatherCubit: Weather fetch failed for city: $cityName, error: $e');
      emit(weatherFailedState(errMessage: '${e.toString()}'));
    }
  }
}
