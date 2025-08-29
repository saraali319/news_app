import 'package:flutter/material.dart';
import 'package:news_app/model/catogery.dart';

import 'catogery_item.dart';

class CatogeryListView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height:100,
        child:
        ListView.builder(itemBuilder: (contex, index) {
          return CatogeryItem(name: catogeries[index].name,);
        }, itemCount: catogeries.length,scrollDirection: Axis.horizontal, ));
  }
}
