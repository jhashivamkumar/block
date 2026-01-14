import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'postbloc.dart';
import 'postevent.dart';
import 'poststate.dart';
import 'repository.dart';
import 'post.dart';

class PostsPage extends StatefulWidget {
  const PostsPage({Key? key}) : super(key: key);

  @override
  State<PostsPage> createState() => _PostsPageState();
}

class _PostsPageState extends State<PostsPage> {
  late final PostBloc _postBloc;

  @override
  void initState() {
    super.initState();

    // ✅ initialize FIRST
    _postBloc = PostBloc(ApiRepository());

    // ✅ then add event
    _postBloc.add(const PostEventRequest());
  }

  @override
  void dispose() {
    _postBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => _postBloc,
      child: Scaffold(
        appBar: AppBar(title: const Text('Posts List')),
        body: BlocListener<PostBloc, Poststate>(
          listener: (context, state) {
            if (state is PostStateError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
            }
          },
          child: BlocBuilder<PostBloc, Poststate>(
            builder: (context, state) {
              if (state is PostStateInitial || state is PostStateLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is PostStateLoaded) {
                return _buildList(state.posts);
              }

              return const SizedBox();
            },
          ),
        ),
      ),
    );
  }

  Widget _buildList(List<Post> posts) {
    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final p = posts[index];

        return Card(
          margin: const EdgeInsets.all(8),
          child: ListTile(
            leading: CircleAvatar(child: Text('${p.id}')),
            title: Text(p.title),
            subtitle: Text(
              p.body,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        );
      },
    );
  }
}
