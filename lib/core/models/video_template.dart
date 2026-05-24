import 'video_effect.dart';

class VideoTemplate {
  final String id;
  final String name;
  final String description;
  final List<VideoEffect> effects;
  final int outputWidth;
  final int outputHeight;
  final int outputBitrate;
  final String codec;
  final double fps;

  VideoTemplate({
    required this.id,
    required this.name,
    required this.description,
    required this.effects,
    this.outputWidth = 1080,
    this.outputHeight = 1920,
    this.outputBitrate = 5000,
    this.codec = 'h264',
    this.fps = 30.0,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'description': description,
    'effects': effects.map((e) => e.toJson()).toList(),
    'outputWidth': outputWidth,
    'outputHeight': outputHeight,
    'outputBitrate': outputBitrate,
    'codec': codec,
    'fps': fps,
  };

  factory VideoTemplate.fromJson(Map<String, dynamic> json) => VideoTemplate(
    id: json['id'] as String,
    name: json['name'] as String,
    description: json['description'] as String,
    effects: (json['effects'] as List)
        .cast<Map<String, dynamic>>()
        .map((e) => _effectFromJson(e))
        .toList(),
    outputWidth: json['outputWidth'] as int? ?? 1080,
    outputHeight: json['outputHeight'] as int? ?? 1920,
    outputBitrate: json['outputBitrate'] as int? ?? 5000,
    codec: json['codec'] as String? ?? 'h264',
    fps: (json['fps'] as num?)?.toDouble() ?? 30.0,
  );

  static VideoEffect _effectFromJson(Map<String, dynamic> json) {
    final type = json['type'] as String;
    final params = json['params'] as Map<String, dynamic>;
    final startFrame = json['startFrame'] as int;
    final endFrame = json['endFrame'] as int?;
    final intensity = (json['intensity'] as num?)?.toDouble() ?? 1.0;

    switch (type) {
      case 'EffectType.rotation':
        return RotationEffect(
          angle: params['angle'] as double,
          startFrame: startFrame,
          endFrame: endFrame,
        );
      case 'EffectType.shadow':
        return ShadowEffect(
          offsetX: params['offsetX'] as double,
          offsetY: params['offsetY'] as double,
          blur: params['blur'] as double,
          opacity: params['opacity'] as double,
          startFrame: startFrame,
          endFrame: endFrame,
        );
      case 'EffectType.chromakey':
        return ChromakeyEffect(
          overlayVideoPath: params['overlayVideoPath'] as String,
          chromakeyColor: params['chromakeyColor'] as int,
          threshold: params['threshold'] as double,
          startFrame: startFrame,
          endFrame: endFrame,
        );
      default:
        throw Exception('Unknown effect type: $type');
    }
  }
}
