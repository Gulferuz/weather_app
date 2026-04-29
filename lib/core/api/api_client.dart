
import 'package:untitled16/core/api/weather_api.dart';
import '../../feature/api_test/models/weather_model.dart';


class WeatherRepository {
  final String apiKey = "28d8d85c89accb2a4bf3f9bce26840f7";

  Future<WeatherModel> getWeather(String city) async {
    final response = await DioClient.dio.get(
      '/weather',
      queryParameters: {
        'q': city,
        'appid': apiKey,
        'units': 'metric',
      },
    );

    return WeatherModel.fromJson(response.data);
  }
}