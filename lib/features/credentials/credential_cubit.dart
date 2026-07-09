import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/polygonid_repository.dart';
import 'credential_state.dart';

class CredentialCubit extends Cubit<CredentialState> {
  final PolygonIdRepository _repository;

  CredentialCubit(this._repository) : super(CredentialInitial());

  Future<void> loadCredentials({
    required String genesisDid,
    required String privateKey,
  }) async {
    emit(CredentialLoading());
    try {
      final credentials = await _repository.getCredentials(
        genesisDid: genesisDid,
        privateKey: privateKey,
      );
      emit(CredentialLoaded(credentials));
    } catch (e) {
      emit(CredentialError(e.toString()));
    }
  }

  Future<void> importCredential({
    required String message,
    required String genesisDid,
    required String privateKey,
  }) async {
    emit(CredentialLoading());
    try {
      await _repository.fetchAndSaveCredential(
        message: message,
        genesisDid: genesisDid,
        privateKey: privateKey,
      );
      await loadCredentials(genesisDid: genesisDid, privateKey: privateKey);
    } catch (e) {
      emit(CredentialError(e.toString()));
    }
  }
}
