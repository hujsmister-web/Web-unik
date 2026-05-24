import '../../core/models/video_template.dart';
import '../repositories/video_repository.dart';

class BatchProcessUsecase {
  final VideoRepository _repository;

  BatchProcessUsecase(this._repository);

  Future<List<String>> call(
    List<String> inputPaths,
    VideoTemplate template,
    Function(int, int) onProgress,
  ) async {
    return await _repository.batchProcessVideos(inputPaths, template, onProgress);
  }
}
