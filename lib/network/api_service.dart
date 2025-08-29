import 'package:dio/dio.dart';
import 'package:news_app/model/article.dart';

class ApiService{
  Dio dio =Dio();
  final _baseurl="https://newsapi.org/";
  Future<List<Article>>getNews({required String category})async{

      var response=await dio.get("https://newsapi.org/"
          "v2/top-headlines?"
          "country=us&catogery=$category&apiKey=a2a8fc4462a84938874d3f825837f3a7");
      Map<String , dynamic> json=response.data;
      List<Article> articles=[

      ];
      for(var item in json['articles']){
        articles.add(Article.fromJson(item));
      }
      return articles;




  /*getNews({required String endPoint, Map<String,dynamic>?query})async{
    var response =await dio.get("$_baseurl$endPoint",
        queryParameters:  query);*/

        /*queryParameters: {
      "country":"us",
      "apiKey":"a2a8fc4462a84938874d3f825837f3a7",
    }*/

  }
}
/*main()async{
  ApiService apiService =ApiService();

  /*apiService.getNews(endPoint: "v2/top-headlines",query:   {"country":"us",
    "apiKey":"a2a8fc4462a84938874d3f825837f3a7",} );*/
}*/