import '../../core/models/video_template.dart';
import '../../data/datasources/video_processor_datasource.dart';

class VideoRepository {
  final VideoProcessorDatasource _datasource;

  VideoRepository(this._datasource);

  Future<String> processVideo(
    String inputPath,
    VideoTemplate template,
  ) async {
    return await _datasource.processVideoWithTemplate(inputPath, template);
  }

  Future<List<String>> batchProcessVideos(
    List<String> inputPaths,
    VideoTemplate template,
    Function(int, int) onProgress,
  ) async {
    return await _datasource.batchProcessVideos(inputPaths, template, onProgress);
  }

  Future<Map<String, dynamic>> getVideoInfo(String videoPath) async {
    return await _datasource.getVideoInfo(videoPath);
  }

  Future<void> clearTempFiles() async {
    return await _datasource.clearTempFiles();
  }
}
