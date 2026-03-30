import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:focusapp/models/sound.dart';

final audioProvider =
    StateNotifierProvider<AudioNotifier, SoundModel?>((ref) {
  return AudioNotifier();
});

class AudioNotifier extends StateNotifier<SoundModel?> {
  final AudioPlayer _player = AudioPlayer();

  AudioNotifier() : super(null);

  Future<void> play(SoundModel sound) async {
    state = sound;
    await _player.stop();
    await _player.setAsset(sound.assetPath);
    await _player.setLoopMode(LoopMode.one);
    await _player.play();
  }

  Future<void> stop() async {
    await _player.stop();
    state = null;
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }
}