// Аба ырайы сервиси - Rest API service

import 'dart:convert';

import 'package:flutter_course/weather_app/constants/api_keys_template.dart';
import 'package:flutter_course/weather_app/models/weather_model.dart';
import 'package:http/http.dart' as http;

class WeatherService {
  // Шаардын аты боюнча аба ырайын алуу

  static Future<WeatherModel> getWeatherByCity(String cityName) async {
    // Эгер сиз АПИ ачкычтарды кошо элек болсоңуз, анда ушул иштейт
    if (ApiKeys.openWeatherApiKey.isEmpty ||
        ApiKeys.openWeatherApiKey == 'Your_Api_key') {
      // Колдонмо катып же ката берип калбашы үчүн, ошол шаардын демо маалыматын гана жиберип турабыз.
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
      // Rest API дареги бизге цельсий боюнча градус алуу үчун керек
      final url =
          '${ApiKeys.baseUrl}?q=$cityName&appid=${ApiKeys.openWeatherApiKey}&units=metric';

      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        return WeatherModel.fromJson(data);
      } else {
        return WeatherModel.mock(citeName: cityName);
      }
    } catch (e) {
      // Итернет жок болуп калса же кандайдыр бир ката берип калса, резервдик маалыматты кайтарып турат
      return WeatherModel.mock(citeName: cityName);
    }
  }

  // Гелокация аркылуу аба ырайын алуу
  // Негизги тапшырма сиздин турган жериңизди телефондун геолокациясы аркылуу аныктап, ошол жердин аба ырайын бериши керек.

  static Future<WeatherModel> getweatherByCoordinates({
    double lat = 42.878445, // Бишкектин туурасынан жайгашкан жери
    double lon = 74.612064, // Бишкектин тигинен жайгашкан жери
  }) async {
    if (ApiKeys.openWeatherApiKey.isEmpty ||
        ApiKeys.openWeatherApiKey == 'Your_Api_Key') {
      return WeatherModel.mock(citeName: 'Bishkek', country: 'Kyrgyzstan');
    }
    try {
      final url =
          '${ApiKeys.baseUrl}?lat=$lat&lon=$lon&appid=${ApiKeys.openWeatherApiKey}&units=metric';

      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        return WeatherModel.fromJson(data);
      } else {
        return WeatherModel.mock();
      }
    } catch (e) {
      return WeatherModel.mock();
    }
  }
}
