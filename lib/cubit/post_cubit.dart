import 'package:bloc_api/model/post_model.dart';
import 'package:bloc_api/repository/post_repository.dart';
import 'package:bloc_api/state/post_state.dart'
    show ErrorState, InitialState, LoadingState, PostState, SuccessState;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PostCubit extends Cubit<PostState> {
  final PostRepository repository;
  PostCubit(this.repository) : super(InitialState());

  Future<void> getData() async {
    emit(LoadingState());

    try {
      final finalData = await repository.fetchPosts();
      emit(SuccessState(finalData));
    } catch (e) {
      emit(ErrorState(e.toString()));
    }
  }
}
