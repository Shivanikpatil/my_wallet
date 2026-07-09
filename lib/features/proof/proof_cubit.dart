import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/polygonid_repository.dart';
import 'proof_state.dart';

class ProofCubit extends Cubit<ProofState> {
  final PolygonIdRepository _repository;

  ProofCubit(this._repository) : super(ProofInitial());

  Future<void> generateProof({
    required String message,
    required String genesisDid,
    required String privateKey,
  }) async {
    emit(ProofLoading("Parsing message..."));
    try {
      final iden3Message = await _repository.parseIden3Message(message);
      
      emit(ProofLoading("Generating proof..."));
      await _repository.generateProof(
        message: iden3Message,
        genesisDid: genesisDid,
        privateKey: privateKey,
      );
      
      emit(ProofSuccess("Proof generated successfully for ${iden3Message.id}"));
    } catch (e) {
      emit(ProofError(e.toString()));
    }
  }
}
