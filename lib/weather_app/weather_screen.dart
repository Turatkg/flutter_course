// Аба ырайы колдонмосунун башкы бетин жасайбыз.
// StatefulWidget - колдонобуз, анткени бул бетте көп маалымат өзгөрүп турат.
// локация баскычы басылганда экран жаңы маалыматтар менен кайрадан курулат, же кайрадан түзүлөт.

import 'package:material_ui/material_ui.dart';
import 'package:flutter_course/weather_app/constants/app_colors.dart';
import 'package:flutter_course/weather_app/models/weather_model.dart';
import 'package:flutter_course/weather_app/services/weather_service.dart';
import 'package:flutter_course/weather_app/widgets/hourly_forecast_widget.dart';
import 'package:flutter_course/weather_app/widgets/weather_art_widget.dart';
import 'package:flutter_course/weather_app/widgets/weather_detail_card.dart';

import 'widgets/city_search_dialog.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  // Аба ырайынын маалыматын сактоочу өзгөрмө
  WeatherModel _weather = WeatherModel.mock();

  // Интернеттен маалымат келип жаткандагы жүктөлүп жатат деген айланып турган нерсе
  bool _isloading = false;

  @override
  void initState() {
    super.initState();
    // Колдонмо биринчи ачылганда демейки катары Бишкектин аба ырайын көрсөтөбүз
    _loadWeatherForCity('Bishkek');
  }

  // Шаардын аты боюнча аба ырайын жүктөө
  Future<void> _loadWeatherForCity(String cityName) async {
    setState(() {
      _isloading = true;
    });

    final weatherData = await WeatherService.getWeatherByCity(cityName);

    setState(() {
      _weather = weatherData;
      _isloading = false;
    });
  }

  // Учурдагы турган жердин аба ырайын ЖПС аркылуу алуу
  Future<void> _loadWeatherByLocation() async {
    setState(() {
      _isloading = true;
    });

    // резерв катары Бишкектин координаттары менен сурайт.
    final weatherData = await WeatherService.getweatherByCoordinates();

    setState(() {
      _weather = weatherData;
      _isloading = false;
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Учурдагы жайгашкан жериңиздин аба ырайы көрсөтүлдү!'),
          duration: Duration(seconds: 3),
          backgroundColor: Color(0xff0284c7),
        ),
      );
    }
  }

  // Шаарды издөө диалогун ачуучу функция

  void _openSearchDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return CitySearchDialog(
          onCitySelected: (onCitySelected) {
            _loadWeatherForCity(onCitySelected);
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Дизайндагыдай асман түстүү арка фонду жасап алабыз
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.gradientTop,
              AppColors.gradientMiddle,
              AppColors.gradientBottom,
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // үстүнкү панелди жасап алабыз. Издөө, локация дегендер болот
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Эң сол тараптагы издөө баскычы
                    IconButton(
                      onPressed: _openSearchDialog,
                      tooltip: 'Шаарды издөө',
                      icon: const Icon(
                        Icons.search,
                        size: 30,
                        color: AppColors.textDark,
                      ),
                    ),

                    // Локация аркылуу аба ырайын алуучу баскыч
                    IconButton(
                      onPressed: _loadWeatherByLocation,
                      tooltip: 'Учурдагы сиз турган жер',
                      icon: const Icon(
                        Icons.gps_fixed,
                        size: 30,
                        color: AppColors.textDark,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // Шаардын жана өлкөнүн аталышын алып келебиз
                Text(
                  '${_weather.cityName}, \n${_weather.country}',
                  style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textDark,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 4),

                // Ошол күндүн датасын чыгарабыз
                Text(
                  _weather.date,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textDark,
                  ),
                ),

                const SizedBox(height: 16),

                // Аба ырайынын температурасы жана биз жасаган виджеттен келе турган иллюстрация
                if (_isloading)
                  const SizedBox(
                    height: 140,
                    child: Center(
                      child: CircularProgressIndicator(
                        color: AppColors.textDark,
                      ),
                    ),
                  )
                else
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Аба ырайынын абалына жараша автоматтык түрдө өзгөрүүчү иллюстрация
                      WeatherArtWidget(condition: _weather.condition),
                      const SizedBox(width: 20),
                      // Температура жана аба ырайынын абалы
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                '${_weather.temperature.round()}',
                                style: const TextStyle(
                                  fontSize: 76,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textDark,
                                  height: 1.0,
                                ),
                              ),
                              const Padding(
                                padding: EdgeInsets.only(
                                  top: 10.0,
                                  left: 2.0,
                                ), // Белгини бир аз ылдый же оңго жылдыруу үчүн
                                child: Text(
                                  '°C',
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.textDark,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          Text(
                            _weather.condition,
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textDark,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                SizedBox(height: 20),
                // аба ырайынын деталь көрсөткүчтөрүн ушул жерге алып келебиз.
                // Жаан чачын виджети

                WeatherDetailCard(
                  icon: Icons.beach_access_rounded,
                  iconColor: AppColors.rainIcon,

                  title: 'RainFall',
                  value: _weather.rainFall,
                ),

                // Батыштан соккон желдин ылдамдыгы
                WeatherDetailCard(
                  icon: Icons.air_rounded,
                  iconColor: AppColors.windIcon,
                  title: 'Wind',
                  value: '${_weather.windSpeed.round()}km/h',
                ),

                // Аба ырайынын нымдуулугу
                WeatherDetailCard(
                  icon: Icons.water_drop_rounded,
                  iconColor: AppColors.humitidyIcon,
                  title: 'Humidity',
                  value: '${_weather.humidity}%',
                ),

                const SizedBox(height: 18),

                // Саттык аба ырайынын көрсөткүчү
                HourlyForecastWidget(hourlyList: _weather.hourlyForecast),

                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
