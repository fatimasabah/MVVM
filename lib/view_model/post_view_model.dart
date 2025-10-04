
import 'package:mvvm/model/Postmodel.dart';

class PostViewModel {
  PostModel? postModel;
  PostViewModel({this.postModel});

  get id => postModel?.id;
  get userid => postModel?.userId;
  get title => postModel?.title?.toUpperCase();
  get body => postModel?.boody;
  
}