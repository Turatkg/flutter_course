// Аба ырайы колдонмосунун башкы бетин жасайбыз.
// StatefulWidget - колдонобуз, анткени бул бетте көп маалымат өзгөрүп турат.
// локация баскычы басылганда экран жаңы маалыматтар менен кайрадан курулат, же кайрадан түзүлөт.

import 'package:geolocator/geolocator.dart';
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

  // Учурдагы турган жердин аба ырайын телефондун чыныгы GPS локациясы аркылуу алуу
  Future<void> _loadWeatherByLocation() async {
    setState(() {
      _isloading = true;
    });

    try {
      // 1. Телефондо локация (GPS) кызматы күйүп турганын текшеребиз
      final bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        setState(() => _isloading = false);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Телефондун локация (GPS) кызматын күйгүзүңүз!'),
              backgroundColor: Colors.redAccent,
            ),
          );
        }
        return;
      }

      // 2. Локацияга уруксат бар-жогун текшеребиз, жок болсо сурайбыз
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        setState(() => _isloading = false);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Локацияны алууга уруксат берилген жок!'),
              backgroundColor: Colors.redAccent,
            ),
          );
        }
        return;
      }

      // 3. Телефондун чыныгы координаттарын (lat, lon) алабыз
      final Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.low,
        ),
      );

      // 4. Ошол чыныгы координаттар боюнча APIден аба ырайын сурайбыз
      final weatherData = await WeatherService.getweatherByCoordinates(
        lat: position.latitude,
        lon: position.longitude,
      );

      setState(() {
        _weather = weatherData;
        _isloading = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Учурдагы жайгашкан жериңиз: ${weatherData.cityName}',
            ),
            duration: const Duration(seconds: 3),
            backgroundColor: const Color(0xff0284c7),
          ),
        );
      }
    } catch (e) {
      setState(() => _isloading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Локацияны аныктоодо ката кетти. Кайра аракет кылыңыз.'),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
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
          child: Column(
            children: [
              // Үстүнкү панел (Издөө жана локация баскычтары) — SingleChildScrollView'дан сыртта турат,
              // ошондуктан экран ылдый скролл болгондо да эч качан жоголуп кетпей, дайыма көрүнүп турат!
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                child: Row(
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
              ),

              // Калган негизги бөлүк скролл болот
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 4,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Шаардын жана өлкөнүн аталышын алып келебиз
                      Text(
                        '${_weather.cityName},\n${_weather.country}',
                        style: const TextStyle(
                          fontSize: 34,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textDark,
                          height: 1.15,
                        ),
                      ),
                      const SizedBox(height: 6),

                      // Ошол күндүн датасын чыгарабыз
                      Text(
                        _weather.date,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textDark,
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Аба ырайынын температурасы жана биз жасаган виджеттен келе турган иллюстрация
                      if (_isloading)
                        const SizedBox(
                          height: 165,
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
                            // Аба ырайынын абалына жараша автоматтык түрдө өзгөрүүчү чоң иллюстрация
                            WeatherArtWidget(
                              condition: _weather.condition,
                              size: 165,
                            ),
                            const SizedBox(width: 12),
                            // Температура жана аба ырайынын абалы
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${_weather.temperature.round()}',
                                      style: const TextStyle(
                                        fontSize: 74,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.textDark,
                                        height: 1.0,
                                      ),
                                    ),
                                    // °C белгиси сандын ортосунда эмес, так жогору бурчунда (superscript) турат
                                    Transform.translate(
                                      offset: const Offset(2, -10),
                                      child: const Text(
                                        '°C',
                                        style: TextStyle(
                                          fontSize: 22,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.textDark,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  _weather.condition,
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.textDark,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),

                      const SizedBox(height: 14),
                      // аба ырайынын деталь көрсөткүчтөрүн ушул жерге алып келебиз.
                      // Жаан чачын виджети (ассетстеги umbrella.png сүрөтү менен)
                      WeatherDetailCard(
                        assetPath: 'assets/weather_app/umbrella.png',
                        title: 'RainFall',
                        value: _weather.rainFall,
                      ),

                      // Батыштан соккон желдин ылдамдыгы (ассетстеги wind.png сүрөтү менен)
                      WeatherDetailCard(
                        assetPath: 'assets/weather_app/wind.png',
                        title: 'Wind',
                        value: '${_weather.windSpeed.round()}km/h',
                      ),

                      // Аба ырайынын нымдуулугу (ассетстеги drop.png сүрөтү менен)
                      WeatherDetailCard(
                        assetPath: 'assets/weather_app/drop.png',
                        title: 'Humidity',
                        value: '${_weather.humidity}%',
                      ),

                      const SizedBox(height: 14),

                      // Сааттык аба ырайынын көрсөткүчү
                      HourlyForecastWidget(hourlyList: _weather.hourlyForecast),

                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
