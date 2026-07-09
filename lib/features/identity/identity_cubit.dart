import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/polygonid_repository.dart';
import '../../data/secure_key_store.dart';
import '../../core/polygonid_env.dart';
import 'identity_state.dart';

class IdentityCubit extends Cubit<IdentityState> {
  final PolygonIdRepository _repository;
  final SecureKeyStore _keyStore;

  IdentityCubit(this._repository, this._keyStore) : super(IdentityInitial());

  Future<void> loadIdentity() async {
    emit(IdentityLoading());
    try {
      String? privateKey = await _keyStore.getPrivateKey();
      bool isNew = false;
      if (privateKey == null) {
        final identity = await _repository.addIdentity();
        privateKey = identity.privateKey;
        await _keyStore.storePrivateKey(privateKey);
        isNew = true;
      }

      final did = await _repository.getDidIdentifier(
        privateKey: privateKey,
        blockchain: PolygonIdEnv.amoy.blockchain,
        network: PolygonIdEnv.amoy.network,
      );

      emit(IdentityLoaded(
        did: did,
        isNew: isNew,
        network: PolygonIdEnv.amoy.network,
      ));
    } catch (e) {
      emit(IdentityError(e.toString()));
    }
  }

  Future<String?> getPrivateKey() async {
    return await _keyStore.getPrivateKey();
  }
}
