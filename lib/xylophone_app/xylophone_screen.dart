import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_course/xylophone_app/xylophone_widget.dart';
import 'package:material_ui/material_ui.dart';

class XylophoneScreen extends StatefulWidget {
  const XylophoneScreen({super.key});

  @override
  State<XylophoneScreen> createState() => _XylophoneScreenState();
}

class _XylophoneScreenState extends State<XylophoneScreen> {
  late final List<AudioPlayer> _audioPlayers;
  late final List<Future<void>> _playerInitFutures;

  static const _notes = [
    (label: 'DO', color: Color(0xFFEF4444)),
    (label: 'RE', color: Color(0xFFF97316)),
    (label: 'MI', color: Color(0xFFEAB308)),
    (label: 'FA', color: Color(0xFF10B981)),
    (label: 'SOL', color: Color(0xFF0EA5E9)),
    (label: 'LA', color: Color(0xFF2563EB)),
    (label: 'SI', color: Color(0xFF7C3AED)),
  ];

  @override
  void initState() {
    super.initState();
    _audioPlayers = List.generate(7, (_) => AudioPlayer());
    _playerInitFutures = List.generate(7, _preparePlayer);
  }

  Future<void> _preparePlayer(int index) async {
    final player = _audioPlayers[index];
    await player.setReleaseMode(ReleaseMode.stop);
    await player.setSource(AssetSource('xylophone/note_${index + 1}.wav'));
  }

  @override
  void dispose() {
    for (final player in _audioPlayers) {
      player.dispose();
    }
    super.dispose();
  }

  Future<void> playSound(int soundNumber) async {
    final index = soundNumber - 1;
    await _playerInitFutures[index];
    final player = _audioPlayers[index];
    await player.seek(Duration.zero);
    await player.resume();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Xylophone App')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: List.generate(_notes.length, (index) {
              final note = _notes[index];
              return XylophoneWidget(
                color: note.color,
                label: note.label,
                onTap: () => playSound(index + 1),
              );
            }),
          ),
        ),
      ),
    );
  }
}
