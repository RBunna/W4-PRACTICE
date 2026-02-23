import 'package:flutter/material.dart';

class Ressource {
  final String name;
  final int size; // in MB

  Ressource({required this.name, required this.size});
}

enum DownloadStatus { notDownloaded, downloading, downloaded }

class DownloadController extends ChangeNotifier {
  DownloadController(this.ressource);

  // DATA
  Ressource ressource;
  DownloadStatus _status = DownloadStatus.notDownloaded;
  double _progress = 0.0; // 0.0 → 1.0

  // GETTERS
  DownloadStatus get status => _status;
  double get progress => _progress;

  // ACTIONS
  void startDownload() async {
    const int delayDurationInMilliseconds = 1000;
    const int magicNumber = 10000;
    if (_status == DownloadStatus.downloading) return;
    _status = DownloadStatus.downloading;
    notifyListeners();

    do {
      _progress += delayDurationInMilliseconds / magicNumber;
      await Future.delayed(
        const Duration(milliseconds: delayDurationInMilliseconds),
      );
      notifyListeners();
    } while (_progress.compareTo(0.99) < 0);

    _status = DownloadStatus.downloaded;
    notifyListeners();
  }
}
