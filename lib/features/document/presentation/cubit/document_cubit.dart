import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:scan/features/document/domain/usecase/scan_use_case.dart';
import 'package:scan/features/document/presentation/cubit/document_state.dart';

@injectable
class DocumentCubit extends Cubit<DocumentState> {
  final ScanUseCase scanUseCase;

  DocumentCubit(this.scanUseCase) : super(const DocumentStateInitial());
  
  
  
  void resetState() {
  emit(const DocumentStateInitial());
}

  Future<void> scanDocument() async {
    emit(const DocumentStateLoading());

    final result = await scanUseCase();

    result.fold(
    (failure) => emit(DocumentStateFailure(failure.message)), 
    (file) =>emit(DocumentStateSuccess(file)),
    );
    
  }
}
