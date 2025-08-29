import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:news_app/widgets/article_item.dart';
import 'package:news_app/widgets/article_list_view.dart';
import 'package:news_app/widgets/catogery_item.dart';

import '../widgets/catogery_list_view.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar:
            AppBar(backgroundColor: Colors.teal[900], title: Text("news app")),
        body: CustomScrollView(
            slivers: [
          
/*    CircleAvatar(backgroundColor: Colors.teal,radius:60,backgroundImage: NetworkImage("https://picsum.photos/250?image=9"),
    child:Text("Sports",style: TextStyle(color:Colors.white),)),
*/   SliverToBoxAdapter(child: CatogeryListView()),
SliverToBoxAdapter(child:           Padding(
  padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
  child: Text("General News",style:TextStyle(color:Colors.black)),
),
    ),
       ArticleListView(),
          
        ]));
  }
}
