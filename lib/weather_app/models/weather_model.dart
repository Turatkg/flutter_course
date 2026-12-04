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

  factory WeatherModel.fromJson(
    Map<String, dynamic> json, {
    List<HourlyForecast>? hourlyForecast,
  }) {
    // Өлкөнүн коду келет, аны биз аталышка айландырып алабыз.
    final String rawCountry = json['sys']?['country'] ?? 'Kyrgyzstan';
    final String countryName = (rawCountry == 'KG') ? 'Kyrgyzstan' : rawCountry;

    final double rawWindSpeed =
        (json['wind']?['speed'] as num?)?.toDouble() ?? 5.3;
    final double windSpeedKmh = (rawWindSpeed * 3.6).roundToDouble();

    // Чыныгы APIден келген жаан-чачын өлчөмүн окуйбуз (эгер жамгыр жок болсо 0mm)
    String rain = '0mm';
    if (json['rain'] != null) {
      if (json['rain']['1h'] != null) {
        rain = '${json['rain']['1h']}mm';
      } else if (json['rain']['3h'] != null) {
        rain = '${json['rain']['3h']}mm';
      }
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
      hourlyForecast: (hourlyForecast != null && hourlyForecast.isNotEmpty)
          ? hourlyForecast
          : HourlyForecast.defaultList(baseTemp: temp.round()),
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
      windSpeed: 19.0,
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
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${weekDays[now.weekday - 1]}, ${month[now.month - 1]} ${now.day}';
  }
}

// Сааттык аба ырайынын модели

class HourlyForecast {
  final String time; // "now" "13:00" "14:00"
  final int temperature; // 19
  final String weatherType; // 'cloud_sun', 'sun', 'cloud', 'rain'
  final bool isCurrent; // Учурдагы убакыт активдүү баскыч сыяктуу болуп турат

  const HourlyForecast({
    required this.time,
    required this.temperature,
    required this.weatherType,
    required this.isCurrent,
  });

  // OpenWeather API'нин /forecast жообунан бир сааттык элементти түзүүчү фабрика
  factory HourlyForecast.fromJson(Map<String, dynamic> json) {
    final int dtSeconds = (json['dt'] as num?)?.toInt() ?? 0;
    final DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(
      dtSeconds * 1000,
    ).toLocal();
    final String formattedHour =
        '${dateTime.hour.toString().padLeft(2, '0')}:00';
    final int temp =
        ((json['main']?['temp'] as num?)?.toDouble() ?? 19.0).round();
    final String mainCondition = json['weather']?[0]?['main'] ?? 'Clouds';

    return HourlyForecast(
      time: formattedHour,
      temperature: temp,
      weatherType: mapConditionToType(mainCondition),
      isCurrent: false,
    );
  }

  // OpenWeather абалынын аталышын ассет иконканын түрүнө айландыруучу жардамчы функция
  static String mapConditionToType(String condition) {
    final cond = condition.toLowerCase();
    if (cond.contains('sun') || cond.contains('clear')) {
      return 'sun';
    } else if (cond.contains('rain') ||
        cond.contains('drizzle') ||
        cond.contains('thunder') ||
        cond.contains('storm')) {
      return 'rain';
    } else if (cond.contains('few') || cond.contains('partly')) {
      return 'cloud_sun';
    } else {
      return 'cloud';
    }
  }

  // Скриншоттогудай сааттык карточкалардын резервдик тизмеси
  static List<HourlyForecast> defaultList({int baseTemp = 19}) {
    return [
      HourlyForecast(
        time: 'now',
        temperature: baseTemp,
        weatherType: 'cloud_sun',
        isCurrent: true,
      ),
      HourlyForecast(
        time: '13:00',
        temperature: baseTemp + 2,
        weatherType: 'sun',
        isCurrent: false,
      ),
      HourlyForecast(
        time: '14:00',
        temperature: baseTemp + 1,
        weatherType: 'sun',
        isCurrent: false,
      ),
      HourlyForecast(
        time: '15:00',
        temperature: baseTemp + 1,
        weatherType: 'cloud',
        isCurrent: false,
      ),
      HourlyForecast(
        time: '16:00',
        temperature: baseTemp,
        weatherType: 'cloud',
        isCurrent: false,
      ),
      HourlyForecast(
        time: '17:00',
        temperature: baseTemp - 1,
        weatherType: 'rain',
        isCurrent: false,
      ),
    ];
  }
}
