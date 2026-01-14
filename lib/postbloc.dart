import 'package:bloc/bloc.dart';
import 'postevent.dart';
import 'poststate.dart';
import 'repository.dart';

class PostBloc extends Bloc<PostEvent, Poststate> {
  final ApiRepository _apirepo;

  PostBloc(this._apirepo) : super(PostStateInitial()) {
    on<PostEventRequest>((event, emit) async {
      try {
        emit(PostStateLoading());
        final postList = await _apirepo.fetchPosts();
        emit(PostStateLoaded(postList));
      } catch (e) {
        emit(PostStateError(e.toString()));
      }
    });
  }
}


