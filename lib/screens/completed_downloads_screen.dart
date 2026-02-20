import 'package:flutter/material.dart';
import '../models/download_item.dart';

class CompletedDownloadsScreen extends StatelessWidget {
  const CompletedDownloadsScreen({super.key});

  static final List<CompletedDownloadItem> _completedDownloads = [
    CompletedDownloadItem(
      name: 'Document 1.pdf',
      size: '12 MB',
      fileType: FileType.document,
    ),
    CompletedDownloadItem(
      name: 'Image 1.jpg',
      size: '25 MB',
      fileType: FileType.image,
    ),
    CompletedDownloadItem(
      name: 'Video 1.mp4',
      size: '50 MB',
      fileType: FileType.video,
    ),
    CompletedDownloadItem(
      name: 'Audio 1.mp3',
      size: '10 MB',
      fileType: FileType.audio,
    ),
    CompletedDownloadItem(
      name: 'Archive 1.zip',
      size: '5 MB',
      fileType: FileType.archive,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111714),
      body: Column(
        children: [
          // Header with back button
          Container(
            color: const Color(0xFF111714),
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: SafeArea(
              bottom: false,
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: const BoxDecoration(
                      color: Colors.transparent,
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      onPressed: () {
                        // Navigate back - handled by bottom nav
                      },
                      icon: const Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ),
                  const Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(right: 48),
                      child: Text(
                        'Completed',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          letterSpacing: -0.015,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Downloads List
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: _completedDownloads.length,
              itemBuilder: (context, index) {
                final download = _completedDownloads[index];
                return _buildCompletedItem(download);
              },
            ),
          ),
        ],
      ),
    );
  }

  IconData _getFileTypeIcon(FileType fileType) {
    switch (fileType) {
      case FileType.document:
        return Icons.description;
      case FileType.image:
        return Icons.image;
      case FileType.video:
        return Icons.videocam;
      case FileType.audio:
        return Icons.music_note;
      case FileType.archive:
        return Icons.archive;
      case FileType.other:
        return Icons.insert_drive_file;
    }
  }

  Widget _buildCompletedItem(CompletedDownloadItem download) {
    return Container(
      color: const Color(0xFF111714),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        constraints: const BoxConstraints(minHeight: 72),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFF29382F),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                _getFileTypeIcon(download.fileType),
                color: Colors.white,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    download.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      height: 1.5,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    download.size,
                    style: const TextStyle(
                      color: Color(0xFF9EB7A8),
                      fontSize: 14,
                      height: 1.43,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Container(
              width: 28,
              height: 28,
              decoration: const BoxDecoration(
                color: Colors.transparent,
                shape: BoxShape.circle,
              ),
              child: IconButton(
                onPressed: () {
                  // Show options menu
                },
                padding: EdgeInsets.zero,
                icon: const Icon(
                  Icons.more_horiz,
                  color: Colors.white,
                  size: 24,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
