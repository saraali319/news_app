import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/manager/news_cubit.dart';

import '../model/catogery.dart';

class CatogeryItem extends StatelessWidget{
  final String name;
  const CatogeryItem({super.key,required this.name});
  @override
  Widget build(BuildContext context) {
 return InkWell(
   onTap: (){
     context.read<NewsCubit>().getNews(category: name);
   },
   child: Container(
     height: 100,
     width: 150,
     margin:EdgeInsets.all(10),
     child:Center(
       child: Text("$name",style: TextStyle(color:Colors.white,fontSize:20),
       ),
     ),
     decoration: BoxDecoration(borderRadius: BorderRadius.circular(30),image: DecorationImage(fit: BoxFit.fill,image: NetworkImage(
          'https://picsum.photos/250?image=9',
     ))),
   ),
 );
  }
  //Request - response
// Get- post- put-Delete- patch

}