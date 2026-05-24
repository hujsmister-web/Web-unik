import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';
import '../providers/video_provider.dart';

class BatchProcessorScreen extends ConsumerStatefulWidget {
  const BatchProcessorScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<BatchProcessorScreen> createState() =>
      _BatchProcessorScreenState();
}

class _BatchProcessorScreenState extends ConsumerState<BatchProcessorScreen> {
  List<String> _selectedVideos = [];
  bool _isProcessing = false;

  @override
  Widget build(BuildContext context) {
    final progress = ref.watch(processingProgressProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Пакетная обработка'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Выберите видео для обработки',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _pickMultipleVideos,
                        icon: const Icon(Icons.folder_open),
                        label: Text(
                          _selectedVideos.isEmpty
                              ? 'Выбрать видео'
                              : 'Выбрано: ${_selectedVideos.length}',
                        ),
                      ),
                    ),
                    if (_selectedVideos.isNotEmpty) ..._buildVideoList(),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            if (_isProcessing)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      LinearProgressIndicator(
                        value: progress.$1 / (progress.$2 > 0 ? progress.$2 : 1),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Обработка: ${progress.$1}/${progress.$2}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
      floatingActionButton: _selectedVideos.isNotEmpty && !_isProcessing
          ? FloatingActionButton.extended(
              onPressed: _startProcessing,
              label: const Text('Начать обработку'),
              icon: const Icon(Icons.play_arrow),
            )
          : null,
    );
  }

  List<Widget> _buildVideoList() {
    return [
      const SizedBox(height: 16),
      const Divider(),
      const SizedBox(height: 8),
      ..._selectedVideos.map((video) {
        final fileName = video.split('/').last;
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: ListTile(
            leading: const Icon(Icons.video_file),
            title: Text(fileName),
            trailing: IconButton(
              icon: const Icon(Icons.close),
              onPressed: () {
                setState(() {
                  _selectedVideos.remove(video);
                });
              },
            ),
          ),
        );
      }).toList(),
    ];
  }

  Future<void> _pickMultipleVideos() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.video,
      allowMultiple: true,
    );

    if (result != null) {
      setState(() {
        _selectedVideos = result.paths.whereType<String>().toList();
      });
    }
  }

  Future<void> _startProcessing() async {
    setState(() => _isProcessing = true);

    try {
      final template = ref.read(videoTemplatesProvider).first;
      // Запустим обработку
      await ref.read(
        batchProcessProvider(((_selectedVideos, template))).future,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Обработка завершена!')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Ошибка: $e')),
        );
      }
    } finally {
      setState(() => _isProcessing = false);
    }
  }
}
