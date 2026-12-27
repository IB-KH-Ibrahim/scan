import 'dart:io';

import 'package:injectable/injectable.dart';
import 'package:scan/core/image_scan/scan_service.dart';
import 'package:scan/features/document/data/data_source/document_scan_data_source.dart';


@LazySingleton(as: DocumentScanDataSource)
class DocumentScanDataSourceImp implements DocumentScanDataSource {
  const DocumentScanDataSourceImp(this._scanService);

  final ScanService _scanService;
  @override
  Future<File> scanDocument() {
    try {
      return _scanService.scanDocument();
    } catch (e) {
      throw Exception(e);
    }
  }
}
