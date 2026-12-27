// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:scan/core/image_scan/scan_service.dart' as _i970;
import 'package:scan/features/document/data/data_source/document_scan_data_source.dart'
    as _i918;
import 'package:scan/features/document/data/data_source/document_scan_data_source_imp.dart'
    as _i224;
import 'package:scan/features/document/data/repository/document_repo_imp.dart'
    as _i641;
import 'package:scan/features/document/domain/repository/document_repo.dart'
    as _i1021;
import 'package:scan/features/document/domain/usecase/scan_use_case.dart'
    as _i438;
import 'package:scan/features/document/presentation/cubit/document_cubit.dart'
    as _i858;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i970.ScanService>(() => _i970.ScanService());
    gh.lazySingleton<_i918.DocumentScanDataSource>(
      () => _i224.DocumentScanDataSourceImp(gh<_i970.ScanService>()),
    );
    gh.lazySingleton<_i1021.DocumentRepo>(
      () => _i641.DocumentRepoImp(gh<_i918.DocumentScanDataSource>()),
    );
    gh.lazySingleton<_i438.ScanUseCase>(
      () => _i438.ScanUseCase(gh<_i1021.DocumentRepo>()),
    );
    gh.factory<_i858.DocumentCubit>(
      () => _i858.DocumentCubit(gh<_i438.ScanUseCase>()),
    );
    return this;
  }
}
