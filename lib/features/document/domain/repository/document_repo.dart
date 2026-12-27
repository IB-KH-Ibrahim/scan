import 'dart:io';

import 'package:scan/core/image_scan/failure_scan.dart';
import 'package:dartz/dartz.dart';

abstract class DocumentRepo {

  Future<Either<FailureScan, File>> scanDocument();

}
