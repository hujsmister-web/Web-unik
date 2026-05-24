import 'dart:io';
import 'package:ffmpeg_kit_flutter/ffmpeg_kit.dart';
import 'package:ffmpeg_kit_flutter/return_code.dart';
import 'package:path_provider/path_provider.dart';
import '../../core/models/video_effect.dart';
import '../../core/models/video_template.dart';

class VideoProcessorDatasource {
  late String _tempDir;
  late String _outputDir;

  Future<void> initialize() async {
    final appDir = await getApplicationDocumentsDirectory();
    _tempDir = '${appDir.path}/temp';
    _outputDir = '${appDir.path}/output';
    
    await Directory(_tempDir).create(recursive: true);
    await Directory(_outputDir).create(recursive: true);
  }

  /// Обработка видео по шаблону
  Future<String> processVideoWithTemplate(
    String inputPath,
    VideoTemplate template,
  ) async {
    final outputPath = '$_outputDir/${DateTime.now().millisecondsSinceEpoch}.mp4';
    
    // Строим FFmpeg команду
    final ffmpegCommand = _buildFFmpegCommand(
      inputPath,
      outputPath,
      template,
    );

    final session = await FFmpegKit.execute(ffmpegCommand);
    final returnCode = await session.getReturnCode();

    if (ReturnCode.isSuccess(returnCode)) {
      return outputPath;
    } else {
      final logs = await session.getLogsAsString();
      throw Exception('FFmpeg error: $logs');
    }
  }

  /// Пакетная обработка видео
  Future<List<String>> batchProcessVideos(
    List<String> inputPaths,
    VideoTemplate template,
    Function(int, int) onProgress,
  ) async {
    final results = <String>[];
    
    for (int i = 0; i < inputPaths.length; i++) {
      try {
        final result = await processVideoWithTemplate(
          inputPaths[i],
          template,
        );
        results.add(result);
        onProgress(i + 1, inputPaths.length);
      } catch (e) {
        print('Error processing ${inputPaths[i]}: $e');
      }
    }
    
    return results;
  }

  /// Построение FFmpeg команды
  String _buildFFmpegCommand(
    String inputPath,
    String outputPath,
    VideoTemplate template,
  ) {
    final buffer = StringBuffer();
    buffer.write('ffmpeg -i "$inputPath"');

    // Добавляем видео фильтры
    final filters = _buildFilterChain(template);
    if (filters.isNotEmpty) {
      buffer.write(' -vf "$filters"');
    }

    // Кодирование
    buffer.write(' -c:v ${template.codec}');
    buffer.write(' -preset faster');
    buffer.write(' -b:v ${template.outputBitrate}k');
    buffer.write(' -r ${template.fps}');
    buffer.write(' -s ${template.outputWidth}x${template.outputHeight}');
    buffer.write(' -c:a aac -b:a 128k');
    buffer.write(' -y "$outputPath"');

    return buffer.toString();
  }

  /// Построение цепи фильтров
  String _buildFilterChain(VideoTemplate template) {
    final filters = <String>[];

    for (final effect in template.effects) {
      switch (effect.type) {
        case EffectType.rotation:
          final angle = effect.params['angle'] as double;
          filters.add('rotate=${angle * 3.14159 / 180}');
          break;
        case EffectType.shadow:
          final offsetX = effect.params['offsetX'] as double;
          final offsetY = effect.params['offsetY'] as double;
          final blur = effect.params['blur'] as double;
          filters.add('boxblur=$blur:$blur');
          break;
        case EffectType.chromakey:
          final threshold = effect.params['threshold'] as double;
          filters.add('chromakey=0x00FF00:$threshold:0.1');
          break;
        case EffectType.scale:
          final scale = effect.params['scale'] as double;
          filters.add('scale=iw*$scale:ih*$scale');
          break;
        case EffectType.brightness:
          final brightness = effect.params['brightness'] as double;
          filters.add('brightness=$brightness');
          break;
        case EffectType.contrast:
          final contrast = effect.params['contrast'] as double;
          filters.add('contrast=$contrast');
          break;
        case EffectType.saturation:
          final saturation = effect.params['saturation'] as double;
          filters.add('saturate=$saturation');
          break;
        default:
          break;
      }
    }

    return filters.join(',');
  }

  /// Получение информации о видео
  Future<Map<String, dynamic>> getVideoInfo(String videoPath) async {
    final session = await FFmpegKit.execute(
      'ffprobe -v error -select_streams v:0 -show_entries stream=width,height,r_frame_rate,duration -of default=noprint_wrappers=1:nokey=1:noescapes=1 "$videoPath"'
    );
    
    final output = await session.getOutput();
    final lines = output.trim().split('\n');
    
    return {
      'width': int.tryParse(lines[0]) ?? 1080,
      'height': int.tryParse(lines[1]) ?? 1920,
      'fps': double.tryParse(lines[2]) ?? 30.0,
      'duration': double.tryParse(lines[3]) ?? 0.0,
    };
  }

  /// Очистка временных файлов
  Future<void> clearTempFiles() async {
    final tempDirectory = Directory(_tempDir);
    if (await tempDirectory.exists()) {
      tempDirectory.deleteSync(recursive: true);
    }
  }
}
