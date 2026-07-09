import 'package:equatable/equatable.dart';
import 'package:polygonid_flutter_sdk/credential/entities/claim_entity.dart';

abstract class CredentialState extends Equatable {
  @override
  List<Object?> get props => [];
}

class CredentialInitial extends CredentialState {}

class CredentialLoading extends CredentialState {}

class CredentialLoaded extends CredentialState {
  final List<ClaimEntity> credentials;
  CredentialLoaded(this.credentials);

  @override
  List<Object?> get props => [credentials];
}

class CredentialError extends CredentialState {
  final String message;
  CredentialError(this.message);

  @override
  List<Object?> get props => [message];
}
