import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/network/api_service.dart';

import '../model/article.dart';
import 'news_state.dart';

class NewsCubit extends Cubit<NewsState>{
  ApiService apiService=ApiService();

  NewsCubit():super( InitialState());
  getNews({required String category})async{
    emit(LoadingState());
    try {
      List<Article>?x;
      x=await apiService.getNews(category: category);
      emit( SuccessState(articles: x));
    } on Exception catch (e) {
   emit(ErrorState(error: e.toString()));
    }


  }

}