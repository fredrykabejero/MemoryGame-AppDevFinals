import 'package:audioplayers/audioplayers.dart';

class MusicManager {
  static final MusicManager _instance = MusicManager._internal();
  factory MusicManager() => _instance;
  MusicManager._internal();

  final AudioPlayer _bgPlayer = AudioPlayer();
  bool _isPlaying = false;

  Future<void> playBackgroundMusic() async {
    if (!_isPlaying) {
      // Configure audio context to allow mixing
      await _bgPlayer.setAudioContext(AudioContext(
        iOS: AudioContextIOS(
          category: AVAudioSessionCategory.playback,
          options: {AVAudioSessionOptions.mixWithOthers},
        ),
        android: AudioContextAndroid(
          isSpeakerphoneOn: false,
          stayAwake: false,
          contentType: AndroidContentType.music,
          usageType: AndroidUsageType.game,
          audioFocus: AndroidAudioFocus.none,
        ),
      ));
      await _bgPlayer.setReleaseMode(ReleaseMode.loop);
      await _bgPlayer.play(AssetSource('sound/background.mp3'));
      _isPlaying = true;
    }
  }

  Future<void> stopBackgroundMusic() async {
    await _bgPlayer.stop();
    _isPlaying = false;
  }

  void dispose() {
    _bgPlayer.dispose();
  }
}