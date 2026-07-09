import 'package:equatable/equatable.dart';

abstract class ProofState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ProofInitial extends ProofState {}

class ProofLoading extends ProofState {
  final String message;
  ProofLoading(this.message);

  @override
  List<Object?> get props => [message];
}

class ProofSuccess extends ProofState {
  final String summary;
  ProofSuccess(this.summary);

  @override
  List<Object?> get props => [summary];
}

class ProofError extends ProofState {
  final String message;
  ProofError(this.message);

  @override
  List<Object?> get props => [message];
}
