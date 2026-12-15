import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../constants/chat_colors.dart';

/// Сүрөттөгүдөй "Flash Chat" жазуусунун ар бир тамгасын
/// толкун сымал анимация менен көтөрүп-түшүрүп көрсөтүүчү виджет.
class AnimatedFlashTitle extends StatefulWidget {
  final String text;
  final double fontSize;

  const AnimatedFlashTitle({
    super.key,
    this.text = 'Flash Chat',
    this.fontSize = 40,
  });

  @override
  State<AnimatedFlashTitle> createState() => _AnimatedFlashTitleState();
}

class _AnimatedFlashTitleState extends State<AnimatedFlashTitle>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final characters = widget.text.split('');

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Hero(
              tag: 'flash_chat_logo',
              child: Icon(
                Icons.bolt_rounded,
                color: ChatColors.flashBolt,
                size: widget.fontSize * 1.45,
              ),
            ),
            const SizedBox(width: 4),
            ...List.generate(characters.length, (index) {
              final char = characters[index];
              if (char == ' ') {
                return SizedBox(width: widget.fontSize * 0.28);
              }

              // Ар бир тамга кезектешип жумшак секирип турат
              final start = index / (characters.length + 2);
              final end = (index + 2) / (characters.length + 2);
              final progress = _controller.value;

              double offsetY = 0;
              if (progress >= start && progress <= end) {
                final localT = (progress - start) / (end - start);
                offsetY = -math.sin(localT * math.pi) * 18;
              }

              return Transform.translate(
                offset: Offset(0, offsetY),
                child: Text(
                  char,
                  style: TextStyle(
                    fontSize: widget.fontSize,
                    fontWeight: FontWeight.w500,
                    color: ChatColors.textDark,
                    letterSpacing: 0.5,
                  ),
                ),
              );
            }),
          ],
        );
      },
    );
  }
}
