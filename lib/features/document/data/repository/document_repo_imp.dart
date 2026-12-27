import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:scan/core/image_scan/failure_scan.dart';
import 'package:scan/features/document/data/data_source/document_scan_data_source.dart';
import 'package:scan/features/document/domain/repository/document_repo.dart';

@LazySingleton(as: DocumentRepo)
class DocumentRepoImp implements DocumentRepo {
  const DocumentRepoImp(this._documentScanDataSource);
  final DocumentScanDataSource _documentScanDataSource;
  @override
  Future<Either<FailureScan, File>> scanDocument() async {
    try {
      final doc = await _documentScanDataSource.scanDocument();

      return Right(doc);
    } catch (error) {
      return Left(FailureScan("The scan was unsuccessful please try again."));
    }
  }
}
