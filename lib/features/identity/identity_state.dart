import 'package:equatable/equatable.dart';

abstract class IdentityState extends Equatable {
  @override
  List<Object?> get props => [];
}

class IdentityInitial extends IdentityState {}

class IdentityLoading extends IdentityState {}

class IdentityLoaded extends IdentityState {
  final String did;
  final bool isNew;
  final String network;

  IdentityLoaded({required this.did, required this.isNew, required this.network});

  @override
  List<Object?> get props => [did, isNew, network];
}

class IdentityError extends IdentityState {
  final String message;

  IdentityError(this.message);

  @override
  List<Object?> get props => [message];
}
