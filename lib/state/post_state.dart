import 'package:bloc_api/model/post_model.dart';
import 'package:equatable/equatable.dart';

abstract class PostState extends Equatable {
  const PostState();
  @override
  List<Object?> get props => [];
}

class InitialState extends PostState {}

class LoadingState extends PostState {}

class SuccessState extends PostState {
  final List<Post> success;

  SuccessState(this.success);
  @override
  List<Object> get props => [success];
}

class ErrorState extends PostState {
  final String error;

  ErrorState(this.error);
  @override
  List<Object?> get props => [error];
}
