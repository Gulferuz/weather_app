
import '../../../core/api/weather_api.dart';

import '../models/weather_model.dart';

class WeatherRepository {
  Future<WeatherModel> getWeather(String city) async {
    final response = await DioClient.dio.get(
      '/weather',
      queryParameters: {
        'q': city,
        'appid': '28d8d85c89accb2a4bf3f9bce26840f7',
        'units': 'metric',
      },
    );

    return WeatherModel.fromJson(response.data);
  }
}