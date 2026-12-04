// Аба ырайынын негизги модели - аба ырайынын калыбы, негизги формасы.
// Бизге аба ырайын сайтынан татаал маалыматтар Json форматта келет, бардык маалыматты колдонбой, бизге керектүүсүн формага салып алуу үчүн бул зарыл.
// Моделди түзүп алуу, экранга керектүү маалыматты чыгарып алууну жеңилдетет.

class WeatherModel {
  final String cityName; // шаардын аты
  final String country; // Өлкөнүн аты, шаар кайсы өлкөгө тиешелүү болсо
  final double temperature;
  final String condition; // Абалы (Rainy, Sunny, Cloudy)
  final String rainFall; // Жаан-чачындын өлчөмү
  final double windSpeed; // Батыштан соккон желдин ылдамдыгы
  final int humidity; // абанын нымдуулугу
  final String date; // Бүгүнкү күндүн датасы
  final List<HourlyForecast> hourlyForecast; // аба ырайынын саттык тизмеси

  const WeatherModel({
    required this.cityName,
    required this.country,
    required this.temperature,
    required this.condition,
    required this.rainFall,
    required this.windSpeed,
    required this.humidity,
    required this.date,
    required this.hourlyForecast,
  });

  // OpenWeather REST API ден келген Json ду Дарт объектке айлантуучу фабрикалык конструктор. (factory constructor);

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    // Өлкөнүн коду келет, аны биз аталышка айландырып алабыз.
    final String rawCountry = json['sys']?['country'] ?? 'Kyrgyzstan';
    final String countryName = (rawCountry == 'KG') ? 'Kyrgyzstan' : rawCountry;

    final double rawWindSpeed =
        (json['wind']?['speed'] as num?)?.toDouble() ?? 5.3;
    final double windSpeedKmh = (rawWindSpeed * 3.6).roundToDouble();

    String rain = '3cm';
    if (json['rain'] != null && json['rain']['1h'] != null) {
      rain = '${json['rain']['1h']}mm';
    }

    final double temp = (json['main']?['temp'] as num?)?.toDouble() ?? 19.0;
    final int hum = (json['main']?['humidity'] as num?)?.toInt() ?? 64;
    final String cond = json['weather']?[0]?['main'] ?? 'Rainy';

    return WeatherModel(
      cityName: json['name'] ?? 'Bishkek',
      country: countryName,
      temperature: temp,
      condition: cond,
      rainFall: rain,
      humidity: hum,
      date: _formatCurrentDate(),
      hourlyForecast: HourlyForecast.defaultList(baseTemp: temp.round()),
      windSpeed: windSpeedKmh,
    );
  }

  // Дизайндагыдай даяр демо модел, АПИ жок болсо же интернет жок болсо ушуну колдонуп турат.

  factory WeatherModel.mock({
    String citeName = 'Bishkek',
    String country = 'Kyrgyzstan',
  }) {
    return WeatherModel(
      cityName: citeName,
      country: country,
      temperature: 19.0,
      condition: 'Rainy',
      rainFall: '3cm',
      windSpeed: 4.0,
      humidity: 64,
      date: 'Tue, Jun 30',
      hourlyForecast: HourlyForecast.defaultList(baseTemp: 19),
    );
  }

  static String _formatCurrentDate() {
    final now = DateTime.now();
    const weekDays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    const month = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Okt',
      'Nov',
      'Dec',
    ];
    return '${weekDays[now.weekday - 1]}, ${month[now.month - 1]} ${now.day}';
  }
}

// Cааттык аба ырайынын модели

class HourlyForecast {
  final String time; // "now" "13:00" "14:00"
  final int temperature; // 19.0
  final String weatherType; // 'rain' 'sun'
  final bool isCurrent; // Учурдагы убакыт активдүү баскыч сыяктуу болуп турат

  const HourlyForecast({
    required this.time,
    required this.temperature,
    required this.weatherType,
    required this.isCurrent,
  });

  static List<HourlyForecast> defaultList({int baseTemp = 19}) {
    return [
      HourlyForecast(
        time: 'now',
        temperature: baseTemp,
        weatherType: 'rain',
        isCurrent: true,
      ),
    ];
  }
}
