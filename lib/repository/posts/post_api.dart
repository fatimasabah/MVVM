import 'package:mvvm/model/Postmodel.dart';
import 'package:mvvm/repository/posts/post_repo.dart';
import 'package:dio/dio.dart';

class PostApi extends Postreposetory {
  @override
  Future<List<PostModel>> getallPost() async {
    List<PostModel> posts = [];
    try {
      final res = await Dio().get("https://jsonplaceholder.typicode.com/posts");
      var list = res.data as List;
      posts = list.map((post) => PostModel.fromJson(post)).toList();
    } catch (e) {
      print(e);
    }
    print(posts);
    return posts;
  }

  @override
  Future<PostModel> getpostbyId(int id) {
  throw UnimplementedError();
  }
}
