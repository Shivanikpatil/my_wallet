import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/polygonid_repository.dart';
import 'circuits_state.dart';

class CircuitsCubit extends Cubit<CircuitsState> {
  final PolygonIdRepository _repository;
  StreamSubscription? _subscription;

  CircuitsCubit(this._repository) : super(CircuitsInitial());

  Future<void> checkAndDownloadCircuits() async {
    try {
      bool isDownloaded = await _repository.isCircuitsDownloaded();
      if (isDownloaded) {
        emit(CircuitsDownloaded());
      } else {
        download();
      }
    } catch (e) {
      emit(CircuitsError(e.toString()));
    }
  }

  void download() {
    _subscription?.cancel();
    _subscription = _repository.downloadCircuits().listen(
      (info) {
        // info.downloaded and info.total might be available
        // Simple progress calculation if available, otherwise just signal downloading
        emit(CircuitsDownloading(0.0)); 
      },
      onError: (error) {
        emit(CircuitsError(error.toString()));
      },
      onDone: () {
        emit(CircuitsDownloaded());
      },
    );
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
