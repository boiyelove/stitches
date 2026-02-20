class DownloadItem {
  final String name;
  final String size;
  final double progress;
  final String percentage;
  final DownloadStatus status;

  const DownloadItem({
    required this.name,
    required this.size,
    required this.progress,
    required this.percentage,
    required this.status,
  });
}

enum DownloadStatus {
  active,
  completed,
  paused,
  failed,
}

class CompletedDownloadItem {
  final String name;
  final String size;
  final FileType fileType;

  const CompletedDownloadItem({
    required this.name,
    required this.size,
    required this.fileType,
  });
}

enum FileType {
  document,
  image,
  video,
  audio,
  archive,
  other,
}
