import 'package:mvvm/model/Postmodel.dart';
import 'package:mvvm/repository/posts/post_repo.dart';


class PostLocal extends Postreposetory{
  @override
  Future<List<PostModel>> getallPost() {
    // TODO: implement getallPost
    throw UnimplementedError();
  }

  @override
  Future<PostModel> getpostbyId(int id) {
    // TODO: implement getpostbyId
    throw UnimplementedError();
  }
 


}
