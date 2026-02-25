import 'package:bloc_api/cubit/post_cubit.dart';
import 'package:bloc_api/repository/post_repository.dart';
import 'package:bloc_api/service/post_service.dart';
import 'package:bloc_api/state/post_state.dart'
    show ErrorState, LoadingState, PostState, SuccessState;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  final repository = PostRepository(PostService());
  runApp(
    BlocProvider(
      create: (context) => PostCubit(repository),

      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<PostCubit>().getData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Bloc Api Test")),

      body: BlocConsumer<PostCubit, PostState>(
        listener: (context, state) {
          if (state is ErrorState) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.error)));
          }
        },

        builder: (context, state) {
          if (state is LoadingState) {
            return CircularProgressIndicator();
          }
          if (state is SuccessState) {
            return ListView.builder(
              itemCount: state.success.length,

              itemBuilder: (context, index) {
                final post = state.success[index];
                return ListTile(
                  title: Text(post.title),
                  subtitle: Text(post.body),
                );
              },
            );
          }
          return Center(child: Text("press to load data"));
        },
      ),
    );
  }
}
