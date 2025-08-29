import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../model/article.dart';

class ArticleItem extends StatelessWidget{
 final Article article;
 const ArticleItem({super.key,required this.article});
  @override
  Widget build(BuildContext context) {
return     Padding(
  padding: const  EdgeInsets.symmetric(horizontal: 20,vertical: 10),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        height: 200,
        width: 400,
        decoration:
      BoxDecoration(
          borderRadius: BorderRadius.only(topRight: Radius.circular(30),
              topLeft: Radius.circular(30) ),
          image: DecorationImage(
    image: NetworkImage(article.urlToImage ?? "https://via.placeholder.com/150"),
              //image:NetworkImage("https://picsum.photos/250?image=9"),
    fit: BoxFit.fill)),),
      SizedBox(height: 5,),
      Text( article.title,
      //Text("Title Title Title Title Title Title Title Title Title  ",
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(color:Colors.black,fontSize:20,fontWeight: FontWeight.bold),),
      SizedBox(height: 5,),

     // Text("Title Title Title Title Title Title Title Title Title  ",
      Text(
        article.description ?? "",
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(color:Colors.grey,fontSize:18,),)
    ],),
);
  }

}