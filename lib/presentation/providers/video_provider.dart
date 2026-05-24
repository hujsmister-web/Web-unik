import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/di/service_locator.dart';
import '../../core/models/video_effect.dart';
import '../../core/models/video_template.dart';
import '../../domain/usecases/process_video_usecase.dart';
import '../../domain/usecases/batch_process_usecase.dart';

final videoTemplatesProvider = StateProvider<List<VideoTemplate>>((ref) {
  return [
    VideoTemplate(
      id: 'template_1',
      name: 'Ротация с тенью',
      description: 'Поворот на 15 градусов с мягкой тенью',
      effects: [
        RotationEffect(
          angle: 15,
          startFrame: 0,
        ),
        ShadowEffect(
          offsetX: 5,
          offsetY: 5,
          blur: 3,
          opacity: 0.3,
          startFrame: 0,
        ),
      ],
    ),
    VideoTemplate(
      id: 'template_2',
      name: 'Хромакей',
      description: 'Наложение видео с зеленым экраном',
      effects: [
        ChromakeyEffect(
          overlayVideoPath: '',
          chromakeyColor: 0x00FF00,
          threshold: 0.1,
          startFrame: 0,
        ),
      ],
    ),
  ];
});

final currentEffectsProvider = StateProvider<List<VideoEffect>>((ref) => []);

final processingProgressProvider = StateProvider<(int, int)>((ref) => (0, 0));

final processVideoProvider = FutureProvider.family<String, (String, VideoTemplate)>(
  (ref, params) async {
    final (inputPath, template) = params;
    final usecase = getIt<ProcessVideoUsecase>();
    return await usecase(inputPath, template);
  },
);

final batchProcessProvider = FutureProvider.family<List<String>, (List<String>, VideoTemplate)>(
  (ref, params) async {
    final (inputPaths, template) = params;
    final usecase = getIt<BatchProcessUsecase>();
    
    return await usecase(
      inputPaths,
      template,
      (current, total) {
        ref.read(processingProgressProvider.notifier).state = (current, total);
      },
    );
  },
);
