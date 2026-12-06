library;

/// Contains references to all assets used in the app, including images, sounds, shaders, and ML models.
/// The references are path strings pointing to the respective asset files.
class Assets {

  // Images
  static const String avatarPlaceholder =
      'packages/assets/images/avatar_placeholder.png';
  static const String appleLogo = 'packages/assets/images/apple_logo.png';
  static const String googleLogo = 'packages/assets/images/google_logo.png';
  static const String qMark = 'packages/assets/images/q.png';
  static const String timerSessionArtwork =
      'packages/assets/images/timer_session_artwork.jpg';
  static const String chantingSessionArtwork =
      'packages/assets/images/chanting_session_artwork.jpg';

  // Sounds
  static const String noSoundResourceUrl =
      'asset:///packages/assets/audio/silent_meditation.mp3';
  static const String smallBellSoundResourceUrl =
      'asset:///packages/assets/audio/small_bell.mp3';
  static const String triangleSoundResourceUrl = 
      'asset:///packages/assets/audio/triangle.mp3';

  // Shaders
  static const String shaderSilkFlow =
      'packages/assets/shaders/silk_flow.frag';
  static const String shaderLinearGradientMask =
      'packages/assets/shaders/linear_gradient_mask.frag';
  static const String shaderParchment =
      'packages/assets/shaders/parchment_paper.frag';
  static const String shaderExponentialGradient =
      'packages/assets/shaders/exponential_gradient.frag';
  static const String shaderGradientTransitionMask =
      'packages/assets/shaders/gradient_transition_mask.frag';

  static const List<String> allShaders = [
    shaderSilkFlow,
    shaderLinearGradientMask,
    shaderParchment,
    shaderExponentialGradient,
    shaderGradientTransitionMask,
  ];

  // ML Models
  static const String nswfModel = 'packages/assets/gantman_nswf_110.tflite';
}
