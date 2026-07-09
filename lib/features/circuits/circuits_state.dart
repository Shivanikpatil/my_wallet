import 'package:equatable/equatable.dart';

abstract class CircuitsState extends Equatable {
  @override
  List<Object?> get props => [];
}

class CircuitsInitial extends CircuitsState {}

class CircuitsDownloading extends CircuitsState {
  final double progress;
  CircuitsDownloading(this.progress);

  @override
  List<Object?> get props => [progress];
}

class CircuitsDownloaded extends CircuitsState {}

class CircuitsError extends CircuitsState {
  final String message;
  CircuitsError(this.message);

  @override
  List<Object?> get props => [message];
}
