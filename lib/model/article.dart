class Article{
  final String title;
  final String ?description;
  final String url;
  final String ?urlToImage;

  const Article({required this.title, required this.description,required this.url, required this.urlToImage});
  factory Article.fromJson(Map<String,dynamic>json){
    return Article(title: json["title"],
        description: json["description"]??"Description not found",
        url: json["url"],
        urlToImage: json["urlToImage"]??"https://via.placeholder.com/150");
  }



}