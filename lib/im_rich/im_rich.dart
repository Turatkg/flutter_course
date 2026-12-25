import 'package:flutter_course/core/theme/course_colors.dart';
import 'package:material_ui/material_ui.dart';

class ImRichScreen extends StatelessWidget {
  const ImRichScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Тапшырма 3'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "I'm Rich",
              style: TextStyle(
                fontSize: 48,
                color: CourseColors.textPrimary,
                fontFamily: 'Sofia',
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(
              width: 300,
              height: 350,
              child: Image.asset(
                'assets/im_rich/images/diamond.png',
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
