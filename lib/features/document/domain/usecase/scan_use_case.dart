



import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:scan/core/image_scan/failure_scan.dart';
import 'package:scan/features/document/domain/repository/document_repo.dart';


@lazySingleton
class ScanUseCase {
    final DocumentRepo _repo;
 const ScanUseCase(this._repo);
Future<Either<FailureScan, File>>call(){
  return _repo.scanDocument();
 }

}
