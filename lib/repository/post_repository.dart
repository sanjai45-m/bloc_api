import 'package:bloc_api/model/post_model.dart';
import 'package:bloc_api/service/post_service.dart';

class PostRepository {
  final PostService postService;
  PostRepository(this.postService);
  Future<List<Post>> fetchPosts() async {
    return await postService.getPosts();
  }
}
