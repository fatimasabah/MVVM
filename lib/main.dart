import 'package:flutter/material.dart';
import 'package:mvvm/views/posts/post_view.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
       home: PostViews() ,
    );
  }
}

