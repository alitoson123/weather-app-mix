import 'package:e_commerce_app/Features/Auth/Data/Repos/auth_repo_impl.dart';
import 'package:e_commerce_app/Features/Auth/Sign_in/Presentation/view_model/sign_in_cubit/sign_in_cubit.dart';
import 'package:e_commerce_app/Core/Navigate/navigate.dart';
import 'package:e_commerce_app/Core/Services/service_locator/sevice_locator.dart';
import 'package:e_commerce_app/Features/Home/View_model/Weather_cubit/weather_cubit.dart';
import 'package:e_commerce_app/Features/Home/View_model/Weather_cubit/weather_cubit_states.dart';
import 'package:e_commerce_app/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  await Supabase.initialize(
    url: 'https://olvokitapumiobibhyse.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im9sdm9raXRhcHVtaW9iaWJoeXNlIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTQ3NDYxNjQsImV4cCI6MjA3MDMyMjE2NH0.cMC550gsUxZF-QM6ZPi0Xh6oZ6GO7kGXJp4nRbnH9Vs',
  );
  setup();
  runApp(WeatherApp());
}

final supabase = Supabase.instance.client;

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => SignInCubit(getIt<AuthRepoImpl>())),
        BlocProvider(create: (context) => WeatherCubit()),
      ],
      child: Builder(
        builder: (context) => BlocBuilder<WeatherCubit, weatherStates>(
          builder: (context, state) {
            return MaterialApp.router(
              debugShowCheckedModeBanner: false,
              theme: ThemeData(
                colorScheme: ColorScheme.fromSeed(seedColor: KPrimaryColor),
                primaryColor: KPrimaryColor,
                scaffoldBackgroundColor: Colors.white,
                appBarTheme: AppBarTheme(
                  centerTitle: true,
                  backgroundColor: getThemeColor(
                    BlocProvider.of<WeatherCubit>(context)
                        .serviceModelObject
                        ?.condition,
                  ),
                  elevation: 0,
                  iconTheme: IconThemeData(color: Colors.black),
                ),
              ),
              routerConfig: Navigate.goRouter,
            );
          },
        ),
      ),
    );
  }
}

MaterialColor getThemeColor(String? weathercondition) {
  if (weathercondition == null) {
    return Colors.blue;
  }
  switch (weathercondition.toLowerCase()) {
    case 'sunny':
      return Colors.amber;
    case 'partly cloudy':
      return Colors.yellow;
    case 'cloudy':
      return Colors.grey;
    case 'overcast':
      return Colors.blueGrey;
    case 'mist':
      return Colors.lightBlue;
    case 'patchy rain possible':
    case 'light rain':
      return Colors.lightGreen;
    case 'moderate rain':
    case 'heavy rain':
      return Colors.green;
    case 'light snow':
    case 'moderate snow':
      return Colors.deepOrange;
    case 'fog':
      return Colors.brown;
    case 'blizzard':
      return Colors.blue;
    default:
      return Colors.blueGrey;
  }
}
