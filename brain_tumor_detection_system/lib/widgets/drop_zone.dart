import 'dart:io';
import 'package:flutter/material.dart';

class DropZone extends StatelessWidget {
  final File? file;
  final VoidCallback onPickGallery;
  final VoidCallback onPickCamera;
  final VoidCallback onClear;

  const DropZone({
    super.key,
    required this.file,
    required this.onPickGallery,
    required this.onPickCamera,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    if (file != null) {
      return _FilePreview(file: file!, onClear: onClear);
    }

    return GestureDetector(
      onTap: onPickGallery,
      child: Container(
        width: double.infinity,
        height: 220,
        decoration: BoxDecoration(
          color: const Color(0xFF111118),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: cs.primary.withOpacity(0.25),
            width: 1.5,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon container
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: cs.primary.withOpacity(0.08),
                shape: BoxShape.circle,
                border: Border.all(color: cs.primary.withOpacity(0.2)),
              ),
              child: Icon(
                Icons.cloud_upload_outlined,
                color: cs.primary,
                size: 28,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'SELECT FILE',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                letterSpacing: 4,
                color: cs.primary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'tap to browse gallery',
              style: TextStyle(
                fontSize: 12,
                color: Colors.white30,
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 20),
            // Camera option
            GestureDetector(
              onTap: onPickCamera,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: cs.secondary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                  border:
                      Border.all(color: cs.secondary.withOpacity(0.3)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.camera_alt_outlined,
                        size: 14, color: cs.secondary),
                    const SizedBox(width: 6),
                    Text(
                      'USE CAMERA',
                      style: TextStyle(
                        fontSize: 11,
                        letterSpacing: 2,
                        color: cs.secondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilePreview extends StatelessWidget {
  final File file;
  final VoidCallback onClear;

  const _FilePreview({required this.file, required this.onClear});

  bool get _isImage {
    final ext = file.path.split('.').last.toLowerCase();
    return ['jpg', 'jpeg', 'png', 'gif', 'webp', 'bmp'].contains(ext);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final fileName = file.path.split('/').last;
    final fileSize = file.lengthSync();
    final fileSizeKb = (fileSize / 1024).toStringAsFixed(1);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF111118),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: cs.primary.withOpacity(0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image preview
          if (_isImage)
            ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(15)),
              child: Image.file(
                file,
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
              ),
            ),

          // File info bar
          Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: cs.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    _isImage ? Icons.image_outlined : Icons.insert_drive_file_outlined,
                    color: cs.primary,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        fileName,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '$fileSizeKb KB',
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.white38,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: onClear,
                  icon: const Icon(Icons.close, size: 18),
                  color: Colors.white38,
                  tooltip: 'Remove file',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
