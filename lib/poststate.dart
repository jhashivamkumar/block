import 'package:equatable/equatable.dart';
import 'post.dart';

abstract class Poststate extends Equatable {
  const Poststate();
  @override
  List<Object?> get props => [];
}

class PostStateInitial extends Poststate {}

class PostStateLoading extends Poststate {}

class PostStateLoaded extends Poststate {
  final List<Post> posts;
  const PostStateLoaded(this.posts);

  @override
  List<Object?> get props => [posts];
}

class PostStateError extends Poststate {
  final String message;
  const PostStateError(this.message);

  @override
  List<Object?> get props => [message];
}
