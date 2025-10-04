
import 'package:flutter/material.dart';
import 'package:mvvm/repository/posts/post_api.dart';
import 'package:mvvm/repository/posts/post_repo.dart';
import 'package:mvvm/view_model/Posts_view_model.dart';
import 'package:mvvm/view_model/post_view_model.dart';

class PostViews extends StatelessWidget {
  PostViews({super.key});
  final data = Homeviewmodel();
//  dependence injection
var homeviewmodel =Homeviewmodel(postreposetory:PostApi());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(data.title)
      
      ),
      body: Center(
        // child: TextButton(onPressed: (){
        //   data.fetchPostviews();
        // }, child: Text("loading data")),
        child: FutureBuilder<List<PostViewModel>>(
          future: homeviewmodel.fetchPostviews(),
          builder: (context,snapshot){
            if(snapshot.connectionState == ConnectionState){
              return CircularProgressIndicator();
            }else {
              var posts =snapshot.data;
              return ListView.builder(
                itemCount: posts?.length,
                itemBuilder: (context,index) => ListTile(
                  title: Text(posts![index].title),
                )
                
                );
            }
          }
          ),
      ),
    );
    
  }
}






