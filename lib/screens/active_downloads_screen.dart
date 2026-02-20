import 'package:flutter/material.dart';
import '../models/download_item.dart';

class ActiveDownloadsScreen extends StatelessWidget {
  const ActiveDownloadsScreen({super.key});

  static final List<DownloadItem> _downloads = [
    DownloadItem(
      name: 'Document.pdf',
      size: '12.5 MB / 25 MB',
      progress: 0.568,
      percentage: '50',
      status: DownloadStatus.active,
    ),
    DownloadItem(
      name: 'Movie.mp4',
      size: '3.2 GB / 10 GB',
      progress: 0.364,
      percentage: '32',
      status: DownloadStatus.active,
    ),
    DownloadItem(
      name: 'Music.mp3',
      size: '100 MB / 100 MB',
      progress: 1.0,
      percentage: '100',
      status: DownloadStatus.completed,
    ),
    DownloadItem(
      name: 'App.apk',
      size: '100 MB / 100 MB',
      progress: 1.0,
      percentage: '100',
      status: DownloadStatus.completed,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111714),
      body: Column(
        children: [
          // Header with settings button
          Container(
            color: const Color(0xFF111714),
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: SafeArea(
              bottom: false,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(width: 48), // Spacer for centering
                  const Text(
                    'Downloads',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      letterSpacing: -0.015,
                    ),
                  ),
                  Container(
                    width: 48,
                    height: 48,
                    decoration: const BoxDecoration(
                      color: Colors.transparent,
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      onPressed: () {
                        // Navigate to settings - handled by bottom nav
                      },
                      icon: const Icon(
                        Icons.settings,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Tab Bar - Visual only, navigation handled by bottom nav
          Container(
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: Color(0xFF3D5245))),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  _buildTab('Active', true),
                  const SizedBox(width: 32),
                  _buildTab('Completed', false),
                  const SizedBox(width: 32),
                  _buildTab('Settings', false),
                ],
              ),
            ),
          ),
          
          // Downloads List
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: _downloads.length,
              itemBuilder: (context, index) {
                final download = _downloads[index];
                return _buildDownloadItem(download);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTab(String title, bool isActive) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 13),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: isActive ? Colors.white : Colors.transparent,
            width: 3,
          ),
        ),
      ),
      child: Text(
        title,
        style: TextStyle(
          color: isActive ? Colors.white : const Color(0xFF9EB7A8),
          fontSize: 14,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.015,
        ),
      ),
    );
  }

  Widget _buildDownloadItem(DownloadItem download) {
    return Container(
      color: const Color(0xFF111714),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        constraints: const BoxConstraints(minHeight: 72),
        child: Row(
          children: [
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
            const SizedBox(width: 16),
            Row(
              children: [
                Container(
                  width: 88,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFF3D5245),
                    borderRadius: BorderRadius.circular(2),
                  ),
                  child: FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: download.progress,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                SizedBox(
                  width: 24,
                  child: Text(
                    download.percentage,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      height: 1.43,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
