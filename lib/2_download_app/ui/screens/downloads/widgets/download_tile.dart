import 'package:flutter/material.dart';

import '../../../theme/theme.dart';
import 'download_controler.dart';

class DownloadTile extends StatelessWidget {
  const DownloadTile({super.key, required this.controller});

  final DownloadController controller;

  IconData get _downloadIcon => switch (controller.status) {
    DownloadStatus.notDownloaded => Icons.download,
    DownloadStatus.downloading => Icons.downloading,
    DownloadStatus.downloaded => Icons.folder,
  };

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (BuildContext context, Widget? child) => Container(
        margin: EdgeInsets.all(8),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
        child: ListTile(
          title: Text(controller.ressource.name),
          subtitle: controller.status == DownloadStatus.notDownloaded ? null : Text(
            '${(controller.progress * 100).toStringAsFixed(0)} % completed - ${(controller.progress * controller.ressource.size).toStringAsFixed(0)} of ${controller.ressource.size} MB',
            style: AppTextStyles.label.copyWith(color: AppColors.textLight),
          ),
          trailing: Icon(_downloadIcon),
          onTap: controller.startDownload,
        ),
      ),
    );
  }
}
