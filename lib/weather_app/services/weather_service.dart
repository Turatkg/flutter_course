// Аба ырайы сервиси - Rest API service

import 'dart:convert';

// Чыныгы API ачкыч сакталган api_keys.dart файлын кошобуз (мурун api_keys_template.dart кошулуп калган болчу)
import 'package:flutter_course/weather_app/constants/api_keys.dart';
import 'package:flutter_course/weather_app/models/weather_model.dart';
import 'package:http/http.dart' as http;

class WeatherService {
  // API ачкычтын бар же жок экенин текшерүүчү жардамчы функция
  static bool get _hasValidApiKey =>
      ApiKeys.openWeatherApiKey.isNotEmpty &&
      ApiKeys.openWeatherApiKey.toLowerCase() != 'your_api_key';

  // Шаардын аты боюнча чыныгы аба ырайын жана сааттык божомолду алуу
  static Future<WeatherModel> getWeatherByCity(String cityName) async {
    // Эгер АПИ ачкыч кошула элек болсо гана демо маалымат кайтарат
    if (!_hasValidApiKey) {
      return WeatherModel.mock(
        citeName: cityName.isEmpty ? 'Bishkek' : cityName,
        country:
            (cityName.toLowerCase() == 'bishkek' ||
                cityName.toLowerCase() == 'osh')
            ? 'Kyrgyzstan'
            : 'world',
      );
    }

    try {
      final encodedCity = Uri.encodeComponent(cityName);

      // Учурдагы аба ырайы жана сааттык божомол үчүн эки сурамды бир убакта жиберебиз
      final weatherUrl =
          '${ApiKeys.baseUrl}?q=$encodedCity&appid=${ApiKeys.openWeatherApiKey}&units=metric';
      final forecastUrl =
          '${ApiKeys.forecastUrl}?q=$encodedCity&appid=${ApiKeys.openWeatherApiKey}&units=metric&cnt=6';

      final responses = await Future.wait([
        http.get(Uri.parse(weatherUrl)),
        http.get(Uri.parse(forecastUrl)),
      ]);

      final weatherResponse = responses[0];
      final forecastResponse = responses[1];

      if (weatherResponse.statusCode == 200) {
        final Map<String, dynamic> weatherData = jsonDecode(
          weatherResponse.body,
        );
        final List<HourlyForecast> hourlyList = _parseHourlyForecast(
          weatherData: weatherData,
          forecastResponse: forecastResponse,
        );
        return WeatherModel.fromJson(weatherData, hourlyForecast: hourlyList);
      } else {
        return WeatherModel.mock(citeName: cityName);
      }
    } catch (e) {
      // Интернет жок болуп калса же ката кетсе, резервдик маалыматты кайтарып турат
      return WeatherModel.mock(citeName: cityName);
    }
  }

  // Геолокация (координаттар) аркылуу чыныгы аба ырайын алуу
  static Future<WeatherModel> getweatherByCoordinates({
    double lat = 42.878445, // Бишкектин туурасынан жайгашкан жери
    double lon = 74.612064, // Бишкектин тигинен жайгашкан жери
  }) async {
    if (!_hasValidApiKey) {
      return WeatherModel.mock(citeName: 'Bishkek', country: 'Kyrgyzstan');
    }

    try {
      final weatherUrl =
          '${ApiKeys.baseUrl}?lat=$lat&lon=$lon&appid=${ApiKeys.openWeatherApiKey}&units=metric';
      final forecastUrl =
          '${ApiKeys.forecastUrl}?lat=$lat&lon=$lon&appid=${ApiKeys.openWeatherApiKey}&units=metric&cnt=6';

      final responses = await Future.wait([
        http.get(Uri.parse(weatherUrl)),
        http.get(Uri.parse(forecastUrl)),
      ]);

      final weatherResponse = responses[0];
      final forecastResponse = responses[1];

      if (weatherResponse.statusCode == 200) {
        final Map<String, dynamic> weatherData = jsonDecode(
          weatherResponse.body,
        );
        final List<HourlyForecast> hourlyList = _parseHourlyForecast(
          weatherData: weatherData,
          forecastResponse: forecastResponse,
        );
        return WeatherModel.fromJson(weatherData, hourlyForecast: hourlyList);
      } else {
        return WeatherModel.mock();
      }
    } catch (e) {
      return WeatherModel.mock();
    }
  }

  // OpenWeather /forecast жообунан сааттык божомол тизмесин түзүүчү жардамчы метод
  static List<HourlyForecast> _parseHourlyForecast({
    required Map<String, dynamic> weatherData,
    required http.Response forecastResponse,
  }) {
    final int currentTemp =
        ((weatherData['main']?['temp'] as num?)?.toDouble() ?? 19.0).round();
    final String currentCond = weatherData['weather']?[0]?['main'] ?? 'Clouds';

    // Биринчи карточка ар дайым учурдагы ("now") аба ырайы болот
    final List<HourlyForecast> result = [
      HourlyForecast(
        time: 'now',
        temperature: currentTemp,
        weatherType: HourlyForecast.mapConditionToType(currentCond),
        isCurrent: true,
      ),
    ];

    if (forecastResponse.statusCode == 200) {
      final Map<String, dynamic> forecastData = jsonDecode(
        forecastResponse.body,
      );
      final List<dynamic> list = forecastData['list'] ?? [];
      for (final item in list) {
        result.add(HourlyForecast.fromJson(item as Map<String, dynamic>));
      }
    }

    return result.length > 1
        ? result
        : HourlyForecast.defaultList(baseTemp: currentTemp);
  }
}
