enum EffectType {
  rotation,
  shadow,
  chromakey,
  scale,
  blur,
  brightness,
  contrast,
  saturation,
}

class VideoEffect {
  final EffectType type;
  final Map<String, dynamic> params;
  final int startFrame;
  final int? endFrame;
  final double intensity;

  VideoEffect({
    required this.type,
    required this.params,
    required this.startFrame,
    this.endFrame,
    this.intensity = 1.0,
  });

  Map<String, dynamic> toJson() => {
    'type': type.toString(),
    'params': params,
    'startFrame': startFrame,
    'endFrame': endFrame,
    'intensity': intensity,
  };
}

class RotationEffect extends VideoEffect {
  RotationEffect({
    required double angle,
    required int startFrame,
    int? endFrame,
  }) : super(
    type: EffectType.rotation,
    params: {'angle': angle},
    startFrame: startFrame,
    endFrame: endFrame,
  );
}

class ShadowEffect extends VideoEffect {
  ShadowEffect({
    required double offsetX,
    required double offsetY,
    required double blur,
    required double opacity,
    required int startFrame,
    int? endFrame,
  }) : super(
    type: EffectType.shadow,
    params: {
      'offsetX': offsetX,
      'offsetY': offsetY,
      'blur': blur,
      'opacity': opacity,
    },
    startFrame: startFrame,
    endFrame: endFrame,
  );
}

class ChromakeyEffect extends VideoEffect {
  ChromakeyEffect({
    required String overlayVideoPath,
    required int chromakeyColor,
    required double threshold,
    required int startFrame,
    int? endFrame,
  }) : super(
    type: EffectType.chromakey,
    params: {
      'overlayVideoPath': overlayVideoPath,
      'chromakeyColor': chromakeyColor,
      'threshold': threshold,
    },
    startFrame: startFrame,
    endFrame: endFrame,
  );
}
