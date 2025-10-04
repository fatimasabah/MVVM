import 'package:dio/dio.dart';
import 'package:mvvm/model/Postmodel.dart';
import 'package:mvvm/repository/posts/post_api.dart';
import 'package:mvvm/repository/posts/post_repo.dart';
import 'package:mvvm/view_model/post_view_model.dart';


class Homeviewmodel {
  String title = "Post";
  // String body = "Body text";

 Postreposetory? postreposetory;
 Homeviewmodel({this.postreposetory});

 Future<List<PostViewModel>> fetchPostviews() async {
   List<PostModel> list = await  postreposetory!.getallPost(); 
   return list.map((post) => PostViewModel(postModel: post)).toList();
  }
}
