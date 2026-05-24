import '../../core/models/video_template.dart';
import '../repositories/video_repository.dart';

class ProcessVideoUsecase {
  final VideoRepository _repository;

  ProcessVideoUsecase(this._repository);

  Future<String> call(
    String inputPath,
    VideoTemplate template,
  ) async {
    return await _repository.processVideo(inputPath, template);
  }
}
