import 'package:flutter_course/core/theme/course_colors.dart';
import 'package:flutter_course/core/theme/course_theme.dart';
import 'package:flutter_course/weather_app/models/weather_model.dart';
import 'package:flutter_course/weather_app/services/weather_service.dart';
import 'package:flutter_course/weather_app/widgets/hourly_forecast_widget.dart';
import 'package:flutter_course/weather_app/widgets/weather_art_widget.dart';
import 'package:flutter_course/weather_app/widgets/weather_detail_card.dart';
import 'package:geolocator/geolocator.dart';
import 'package:material_ui/material_ui.dart';

import 'widgets/city_search_dialog.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  WeatherModel _weather = WeatherModel.mock();
  bool _isloading = false;

  @override
  void initState() {
    super.initState();
    _loadWeatherForCity('Bishkek');
  }

  Future<void> _loadWeatherForCity(String cityName) async {
    setState(() {
      _isloading = true;
    });

    final weatherData = await WeatherService.getWeatherByCity(cityName);

    if (!mounted) return;
    setState(() {
      _weather = weatherData;
      _isloading = false;
    });
  }

  Future<void> _loadWeatherByLocation() async {
    setState(() {
      _isloading = true;
    });

    try {
      final bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        setState(() => _isloading = false);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Телефондун локация (GPS) кызматын күйгүзүңүз!'),
              backgroundColor: CourseColors.error,
            ),
          );
        }
        return;
      }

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
              backgroundColor: CourseColors.error,
            ),
          );
        }
        return;
      }

      final Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.low,
        ),
      );

      final weatherData = await WeatherService.getweatherByCoordinates(
        lat: position.latitude,
        lon: position.longitude,
      );

      if (!mounted) return;
      setState(() {
        _weather = weatherData;
        _isloading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Учурдагы жайгашкан жериңиз: ${weatherData.cityName}'),
          duration: const Duration(seconds: 3),
          backgroundColor: CourseColors.primary,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _isloading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Локацияны аныктоодо ката кетти. Кайра аракет кылыңыз.'),
          backgroundColor: CourseColors.error,
        ),
      );
    }
  }

  void _openSearchDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return CitySearchDialog(
          onCitySelected: (city) {
            _loadWeatherForCity(city);
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Аба ырайы'),
        actions: [
          IconButton(
            onPressed: _openSearchDialog,
            tooltip: 'Шаарды издөө',
            icon: const Icon(Icons.search_rounded),
          ),
          IconButton(
            onPressed: _loadWeatherByLocation,
            tooltip: 'Учурдагы сиз турган жер',
            icon: const Icon(Icons.my_location_rounded),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: CourseDecorations.heroCard(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${_weather.cityName}, ${_weather.country}',
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                _weather.date,
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white.withValues(alpha: 0.78),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(
                              CourseRadius.pill,
                            ),
                          ),
                          child: Text(
                            _weather.condition,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    if (_isloading)
                      const SizedBox(
                        height: 140,
                        child: Center(
                          child: CircularProgressIndicator(color: Colors.white),
                        ),
                      )
                    else
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          WeatherArtWidget(
                            condition: _weather.condition,
                            size: 130,
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${_weather.temperature.round()}',
                                style: const TextStyle(
                                  fontSize: 68,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                  height: 1.0,
                                ),
                              ),
                              const Padding(
                                padding: EdgeInsets.only(top: 6, left: 2),
                                child: Text(
                                  '°C',
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              WeatherDetailCard(
                assetPath: 'assets/weather_app/umbrella.png',
                title: 'RainFall',
                value: _weather.rainFall,
              ),
              WeatherDetailCard(
                assetPath: 'assets/weather_app/wind.png',
                title: 'Wind',
                value: '${_weather.windSpeed.round()} km/h',
              ),
              WeatherDetailCard(
                assetPath: 'assets/weather_app/drop.png',
                title: 'Humidity',
                value: '${_weather.humidity}%',
              ),
              const SizedBox(height: 18),
              HourlyForecastWidget(hourlyList: _weather.hourlyForecast),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
