import '../model/article.dart';
abstract class NewsState{}
class InitialState extends NewsState{}
class LoadingState extends NewsState{}
class SuccessState extends NewsState{
  final List<Article> articles;

  SuccessState({required this.articles});
}
class ErrorState  extends NewsState{
  final String error;

  ErrorState({required this.error});
}