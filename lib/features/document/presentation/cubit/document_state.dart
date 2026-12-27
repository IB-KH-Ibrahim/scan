
import 'dart:io';
import 'package:equatable/equatable.dart';

abstract class DocumentState extends Equatable {
  const DocumentState();
    @override
  List<Object?> get props => [];

}
class DocumentStateInitial extends DocumentState {
  const DocumentStateInitial();
}
class DocumentStateLoading extends DocumentState {
  const DocumentStateLoading();
}
class DocumentStateSuccess extends DocumentState {
  final File file;
  const DocumentStateSuccess(this.file);

  @override
  List<Object?> get props => [file];
}
class DocumentStateFailure extends DocumentState {
  final String message;
  const DocumentStateFailure(this.message);
    @override
  List<Object?> get props => [message];


    }