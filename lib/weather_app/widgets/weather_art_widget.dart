import 'package:material_ui/material_ui.dart';

// Динамыкалык аба ырайынын иллюстрациялык сүрөттөрүнүн виджетин жасайбыз

class WeatherArtWidget extends StatelessWidget {
  // аба ырайынын негизги абалдары (Clear, Rain, Clouds, Snow, Thunderstorm ж.б.)
  final String condition;
  final double size;

  // Эгер true болсо assets/weather_app/ папкасындагы даяр сүрөттөрдү колдонот.
  // Эгер false болсо, төмөндө код менен тартылган эски виджеттерди көрсөтөт (код сакталып турат).
  final bool useAssets;

  const WeatherArtWidget({
    super.key,
    required this.condition,
    this.size = 140,
    this.useAssets = true,
  });

  @override
  Widget build(BuildContext context) {
    // Демейки абалда ассетстеги даяр иконкаларды көрсөтөбүз
    if (useAssets) {
      return _buildAssetIcon(size);
    }

    // Код менен тартылган мурунку иконкалар (өчүрүлгөн жок, резерв катары сакталып турат)
    final cond = condition.toLowerCase();

    // ачык аба ырайы (Sunny / clear)
    if (cond.contains('sun') || cond.contains('clear')) {
      return _buildSunny(size);
    }
    // Эгер аба ырайы карлуу болсо
    else if (cond.contains('snow')) {
      return _buildSnowy(size);
    }
    // Аба ырайы бороондуу же чагылгандуу болсо
    else if (cond.contains('thunder') || cond.contains('storm')) {
      return _buildthunderStorm(size);
    }
    // Аба ырайы булуттуу болсо
    else if (cond.contains('cloud') || cond.contains('overcast')) {
      return _buildCloudy(size);
    }
    // Жамгырлуу болсо же демейки катары ушул келет.
    else {
      return _buildRainy(size);
    }
  }

  // Ассетстеги сүрөттөрдү аба ырайынын абалына жараша тандап көрсөтүүчү метод
  Widget _buildAssetIcon(double size) {
    final cond = condition.toLowerCase();
    String assetPath;

    if (cond.contains('sun') || cond.contains('clear')) {
      // Ачык, күнөстүү аба ырайы
      assetPath = 'assets/weather_app/sun.png';
    } else if (cond.contains('thunder') || cond.contains('storm')) {
      // Бороондуу же нөшөрлүү жамгыр
      assetPath = 'assets/weather_app/rainy.png';
    } else if (cond.contains('rain') || cond.contains('drizzle')) {
      // Жамгырлуу аба ырайы (скриншоттогу күн, булут жана тамчылар)
      assetPath = 'assets/weather_app/cludy.png';
    } else if (cond.contains('overcast') || cond.contains('mist') || cond.contains('fog')) {
      // Калың булуттуу же тумандуу аба ырайы
      assetPath = 'assets/weather_app/cloud.png';
    } else if (cond.contains('cloud')) {
      // Жарым-жартылай булуттуу (күн жана булут)
      assetPath = 'assets/weather_app/cloud_sun.png';
    } else {
      // Демейки сүрөт
      assetPath = 'assets/weather_app/cludy.png';
    }

    return SizedBox(
      width: size,
      height: size,
      child: Image.asset(
        assetPath,
        fit: BoxFit.contain,
      ),
    );
  }

  Widget _buildSunny(double size) {
    return SizedBox(
      width: size,
      height: size,
      child: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Күндүн сырткы көрүнүшү
            Container(
              width: size * 0.85,
              height: size * 0.85,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xffffe082).withValues(alpha: 0.35),
              ),
            ),
            Container(
              width: size * 0.72,
              height: size * 0.72,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xffffe082).withValues(alpha: 0.45),
              ),
            ),
            // негизги күн шары
            Container(
              width: size * 0.58,
              height: size * 0.58,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const RadialGradient(
                  colors: [
                    Color(0xfffff9c4),
                    Color(0xffffb300),
                    Color(0xfff57c00),
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xffffb300).withValues(alpha: 0.6),
                    blurRadius: 20,
                    spreadRadius: 4,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Булуттуу аба ырайынын виджети жамгырсыз эле булут жана күн.

  Widget _buildCloudy(double size) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          // Булуттун үстү жак, аркасындагы күн
          Positioned(
            top: size * 0.08,
            left: size * 0.12,
            child: _buildSunCircle(size * 0.44),
          ),
          // Күндүн бери жагындагы ак булут.
          Positioned(
            top: size * 0.28,
            left: size * 0.05,
            right: size * 0.05,
            child: _buildCloudBody(size, isDark: false),
          ),
        ],
      ),
    );
  }

  // Жамгырлуу аба ырайы (Күн, булут, жамгыр тамчылары)
  Widget _buildRainy(double size) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          // Арка тараптагы күн
          Positioned(
            top: size * 0.08,
            left: size * 0.12,
            child: _buildSunCircle(size * 0.44),
          ),
          // Күндүн бери жагындагы ак булут.
          Positioned(
            top: size * 0.22,
            left: size * 0.05,
            right: size * 0.05,
            child: _buildCloudBody(size, isDark: false),
          ),
          // Жамгырдын тамчылары
          Positioned(
            bottom: size * 0.05,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildRainDrop(size),
                SizedBox(width: size * 0.08),
                _buildRainDrop(size),
                SizedBox(width: size * 0.08),
                _buildRainDrop(size),
                SizedBox(width: size * 0.08),
                _buildRainDrop(size),
                SizedBox(width: size * 0.08),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Карлуу аба ырайы
  Widget _buildSnowy(double size) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          Positioned(
            top: size * 0.2,
            left: size * 0.05,
            right: size * 0.05,
            child: _buildCloudBody(size, isDark: false),
          ),
          // Кар бүртүкчөлөрү
          Positioned(
            bottom: size * 0.05,
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.ac_unit, color: Colors.white, size: 16),
                SizedBox(width: 8),
                Icon(Icons.ac_unit, color: Colors.lightBlue, size: 18),
                SizedBox(width: 8),
                Icon(Icons.ac_unit, color: Colors.white, size: 16),
                SizedBox(width: 8),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Бул болсо бороондуу аба ырайы, чагылганы менен
  Widget _buildthunderStorm(double size) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          // Кара, бороондуу булут
          Positioned(
            top: size * 0.18,
            left: size * 0.05,
            right: size * 0.05,
            child: _buildCloudBody(size, isDark: true),
          ),
          // Чагылган
          Positioned(
            bottom: size * 0.02,
            child: const Icon(
              Icons.bolt_rounded,
              color: Colors.amber,
              size: 40,
            ),
          ),
        ],
      ),
    );
  }

  // Жардамчы бөлүктөр, жардамчы виджеттер
  Widget _buildSunCircle(double circleSize) {
    return Container(
      width: circleSize,
      height: circleSize,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const RadialGradient(
          colors: [Color(0xffffe082), Color(0xffffb300), Color(0xfff57c00)],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xffffb300).withValues(alpha: 0.5),
            blurRadius: 16,
            spreadRadius: 2,
          ),
        ],
      ),
    );
  }

  Widget _buildCloudBody(double parentSize, {required bool isDark}) {
    final cloudColor = isDark ? const Color(0xff546e7a) : Colors.white;

    return Container(
      height: parentSize * 0.44,
      decoration: BoxDecoration(
        color: cloudColor,
        borderRadius: BorderRadius.circular(parentSize * 0.22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 14,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: -parentSize * 0.18,
            left: parentSize * 0.22,
            child: Container(
              width: parentSize * 0.38,
              height: parentSize * 0.38,
              decoration: BoxDecoration(
                color: cloudColor,
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            top: -parentSize * 0.09,
            left: parentSize * 0.1,
            child: Container(
              width: parentSize * 0.28,
              height: parentSize * 0.28,
              decoration: BoxDecoration(
                color: cloudColor,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRainDrop(double parentSize) {
    return Container(
      width: parentSize * 0.038,
      height: parentSize * 0.085,
      decoration: BoxDecoration(
        color: const Color(0xff29b6f6),
        borderRadius: BorderRadius.circular(parentSize * 0.02),
        boxShadow: [
          BoxShadow(
            color: const Color(0xff29b6f6).withValues(alpha: 0.3),
            blurRadius: 4,
          ),
        ],
      ),
    );
  }
}
