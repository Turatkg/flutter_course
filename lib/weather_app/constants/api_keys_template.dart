// Your Api KEY - деген жерге өзүңүздүн OpenWeather сайтынан алган ачкычыңызды коюп алыңыз!

// Жана дагы өз ачкычыңызды, Гитхабга ачык чыгарып жибербей, гитигнор файлына киргизип, сөзсүз коргоп коюңуз!

// Бул ачкыч туура иштеши үчүн, сизде сөзсүз түрдө api_keys.dart файлы болушу кажет.

class ApiKeys {
  // OpenWeather сайтынан алган жеке АПИ ачкычты, ушул жерге кошобуз.
  static const String openWeatherApiKey = "Your_API_KEY";

  // OpenWeatherMap сайтынын учурдагы аба ырайы үчүн Rest API базалык дареги.
  static const String baseUrl =
      'https://api.openweathermap.org/data/2.5/weather';

  // Сааттык (ар 3 сааттык) божомолду алуу үчүн Rest API дареги.
  static const String forecastUrl =
      'https://api.openweathermap.org/data/2.5/forecast';
}
