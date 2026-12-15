import 'package:material_ui/material_ui.dart';

/// Колдонмонун бир нече бетинде (Welcome, Login, Register) кайталанып
/// колдонулуучу тоголок, көлөкөлүү универсалдуу баскыч виджети.
/// Бир эле кодду ар бир экранга кайра-кайра жазбаш үчүн өзүнчө виджетке чыгарылды.
class RoundedActionButton extends StatelessWidget {
  /// Баскычтын ичинде көрүнө турган жазуу (мисалы: "Login" же "Register").
  final String title;

  /// Баскычтын негизги фонунун жана көлөкөсүнүн түсү.
  final Color color;

  /// Баскычты басканда аткарыла турган функция.
  final VoidCallback? onPressed;

  /// true болсо — жазуунун ордуна жүктөлүү индикаторун (CircularProgressIndicator)
  /// көрсөтүп, кайра басылуудан убактылуу бөгөттөйт (мисалы, Supabase'ге сурам кеткенде).
  final bool isLoading;

  const RoundedActionButton({
    super.key,
    required this.title,
    required this.color,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      // Баскычтардын өйдө-ылдый аралыгын сактоо үчүн
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Container(
        // Баскычка жумшак түстүү көлөкө (shadow) берүү
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.35),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Material(
          color: color,
          borderRadius: BorderRadius.circular(30),
          // InkWell — баскычты басканда суу толкуну сымал (ripple) эффект берет
          child: InkWell(
            borderRadius: BorderRadius.circular(30),
            // Жүктөлүп жатканда кайра басылбашы үчүн onTap'ты null кылабыз
            onTap: isLoading ? null : onPressed,
            child: SizedBox(
              height: 52,
              width: double.infinity,
              child: Center(
                // Эгер серверден жооп күтүлүп жатса спиннер, болбосо текст көрсөтүлөт
                child: isLoading
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: Colors.white,
                        ),
                      )
                    : Text(
                        title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.5,
                        ),
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
