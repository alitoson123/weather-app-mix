# Weather App with Accounts

A Flutter weather app with Supabase sign-in. It extends my first [Weather App](https://github.com/alitoson123/Weather-app).

![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white) ![Supabase](https://img.shields.io/badge/Supabase-3FCF8E?logo=supabase&logoColor=white) ![Bloc](https://img.shields.io/badge/State-Bloc%2FCubit-5A45FF)

## Features

- Email and Google sign-in with Supabase Auth
- Stays signed in between launches
- City search with daily average, highest and lowest temperature
- App colors that follow the weather condition
- Animated splash screen

## Tech stack

Flutter · Bloc/Cubit · Supabase Auth · Dio · WeatherAPI · go_router · get_it · dartz

## Project structure

```text
lib/
├── Core/        auth and weather services, routing, errors, shared widgets
└── Features/    Auth, Home, Search, Weather_info, No_weather, Splash
```

## Getting started

You need the Flutter SDK (Dart 3.6.2 or newer) and an Android or iOS device or emulator.

```bash
git clone https://github.com/alitoson123/weather-app-mix.git
cd weather-app-mix
flutter pub get
flutter run
```

To use your own services, set the Supabase URL and anon key in `lib/main.dart`, the Google web client ID in `firebase_auth_service.dart`, and a [WeatherAPI](https://www.weatherapi.com) key in `service_func.dart`.

## Author

**Ali Toson**, Flutter developer · [Portfolio](https://ali-toson.vercel.app) · [LinkedIn](https://www.linkedin.com/in/ali-toson/) · [GitHub](https://github.com/alitoson123)
