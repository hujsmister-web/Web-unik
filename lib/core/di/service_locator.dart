import 'package:get_it/get_it.dart';
import '../../data/datasources/video_processor_datasource.dart';
import '../../domain/repositories/video_repository.dart';
import '../../domain/usecases/process_video_usecase.dart';
import '../../domain/usecases/batch_process_usecase.dart';

final getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  // Datasources
  final videoProcessorDS = VideoProcessorDatasource();
  await videoProcessorDS.initialize();
  getIt.registerSingleton<VideoProcessorDatasource>(videoProcessorDS);

  // Repositories
  getIt.registerSingleton<VideoRepository>(
    VideoRepository(getIt<VideoProcessorDatasource>()),
  );

  // Use cases
  getIt.registerSingleton<ProcessVideoUsecase>(
    ProcessVideoUsecase(getIt<VideoRepository>()),
  );
  getIt.registerSingleton<BatchProcessUsecase>(
    BatchProcessUsecase(getIt<VideoRepository>()),
  );
}
