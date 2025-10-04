
import 'package:mvvm/model/Postmodel.dart';

abstract class Postreposetory{
    Future <List<PostModel>> getallPost();
    
    Future<PostModel> getpostbyId(int id);

}