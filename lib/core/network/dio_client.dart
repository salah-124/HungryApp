import 'package:dio/dio.dart';
import 'package:hungry_app/core/utils/pref_healper.dart';

//// Auth Api
class DioClient {
  final Dio _AuthDio = Dio(
    BaseOptions(
      baseUrl: 'https://api.escuelajs.co/api/v1',
      headers: {'Content-Type': 'application/json'},
    ),
  );

  //// Burger Api

  final Dio _BurgerDio = Dio(
    BaseOptions(
      baseUrl: 'https://kfc-chickens.p.rapidapi.com',
      headers: {
        'Content-Type': 'application/json',
        'x-rapidapi-host': 'kfc-chickens.p.rapidapi.com',
        'x-rapidapi-key': 'c16ed62c67mshc3b54653858c2e9p1a4417jsn79c61120493e',
      },
    ),
  );
  DioClient() {
    _BurgerDio.interceptors.add(
      LogInterceptor(requestBody: true, responseBody: true),
    );
    _BurgerDio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await PrefHealper.getToken();
          if (token != null &&
              token.toString().isNotEmpty &&
              token != 'guest') {
            options.headers['Authorization'] = 'Bearer $token';
          }
          handler.next(options);
        },
      ),
    );
  }
  Dio get dio => _AuthDio;
  Dio get dioBurger => _BurgerDio;
}
