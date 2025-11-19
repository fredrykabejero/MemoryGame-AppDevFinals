import 'package:audioplayers/audioplayers.dart';

class SfxManager {
  static final SfxManager _instance = SfxManager._internal();
  factory SfxManager() => _instance;
  SfxManager._internal() {
    _initialize();
  }
  // Keep separate players for each sound effect
  final AudioPlayer _correctPlayer = AudioPlayer();
  final AudioPlayer _wrongPlayer = AudioPlayer();
  bool _initialized = false;

  Future<void> _initialize() async {
    if (_initialized) return;
    // Configure audio context once during initialization
    await _correctPlayer.setAudioContext(AudioContext(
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

    await _wrongPlayer.setAudioContext(AudioContext(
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

    await _correctPlayer.setReleaseMode(ReleaseMode.release);
    await _wrongPlayer.setReleaseMode(ReleaseMode.release);

    _initialized = true;
  }

  Future<void> playCorrect() async {
    await _initialize();
    await _correctPlayer.play(AssetSource('sound/Correct.mp3'));
  }

  Future<void> playWrong() async {
    await _initialize();
    await _wrongPlayer.play(AssetSource('sound/Wrong.mp3'));
  }

  // Optional: Clean up resources when done
  void dispose() {
    _correctPlayer.dispose();
    _wrongPlayer.dispose();
  }
}