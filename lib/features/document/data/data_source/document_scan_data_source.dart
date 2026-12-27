import 'dart:io';

abstract class DocumentScanDataSource {
  Future<File> scanDocument();
}
