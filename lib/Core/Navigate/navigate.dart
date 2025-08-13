import 'package:e_commerce_app/Features/Auth/Sign_in/Presentation/Views/sign_in_view.dart';
import 'package:e_commerce_app/Features/Home/Views/home_page.dart';
import 'package:e_commerce_app/Features/No_weather/Views/no_weather.dart';
import 'package:e_commerce_app/Features/Search/Views/search_page.dart';
import 'package:e_commerce_app/Features/Weather_info/weather_info.dart';
import 'package:e_commerce_app/Features/Splash/Views/splash_view.dart';
import 'package:go_router/go_router.dart';
import '../../Features/Auth/Sign_up/Presentation/Views/complete_sign_up_view.dart';
import '../../Features/Auth/Sign_up/Presentation/Views/sign_up_view.dart';

class Navigate {
  static String KSplashPage = '/splash';
  static String KSignInPage = '/signin';
  static String KSignUpPage = '/SignUp';
  static String KCompleteSignUpPage = '/CompleteSignUp';
  static String KHomePage = '/home';
  static String KNoweatherPage = '/Noweather';
  static String KSearchPage = '/Search';
  static String KWeatherInfoPage = '/WeatherInfo';

  static final GoRouter goRouter = GoRouter(
    initialLocation: KSplashPage,
    routes: [
      GoRoute(
        path: KSplashPage,
        builder: (context, state) => SplashView(),
      ),
      GoRoute(
        path: KSignInPage,
        builder: (context, state) => SignInView(),
      ),
      GoRoute(
        path: KSignUpPage,
        builder: (context, state) => SignUpView(),
      ),
      GoRoute(
        path: KCompleteSignUpPage,
        builder: (context, state) => CompleteSignUpView(),
      ),
      GoRoute(
        path: KHomePage,
        builder: (context, state) => HomeView(),
      ),
      GoRoute(
        path: KNoweatherPage,
        builder: (context, state) => NoWeather(),
      ),
      GoRoute(
        path: KSearchPage,
        builder: (context, state) => SearchPage(),
      ),
      GoRoute(
        path: KWeatherInfoPage,
        builder: (context, state) => WeatherInfo(),
      ),
    ],
  );
}
