import 'package:flutter_course/core/theme/course_colors.dart';
import 'package:flutter_course/core/theme/course_theme.dart';
import 'package:flutter_course/visit_card/contact_card_widget.dart';
import 'package:material_ui/material_ui.dart';

class VisitCardScreen extends StatelessWidget {
  const VisitCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Visit Card')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 32,
                  ),
                  decoration: CourseDecorations.heroCard(),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.6),
                            width: 2.5,
                          ),
                        ),
                        child: const CircleAvatar(
                          radius: 56,
                          backgroundImage: AssetImage(
                            'assets/visit_card/images/logo.png',
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Turat Alybaev',
                        style: TextStyle(
                          fontSize: 34,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontFamily: 'Pacifico',
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'FLUTTER DEVELOPER',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.white.withValues(alpha: 0.85),
                          letterSpacing: 2,
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(top: 16),
                        height: 1.2,
                        width: 120,
                        color: CourseColors.primaryBorder.withValues(
                          alpha: 0.4,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                const ContactCardWidget(
                  icon: Icons.phone_outlined,
                  label: 'Телефон',
                  text: '0 227 123 456',
                ),
                const SizedBox(height: 12),
                const ContactCardWidget(
                  icon: Icons.mail_outlined,
                  label: 'Электрондук почта',
                  text: 'turat@appitc.com',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
