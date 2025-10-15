
import 'package:app/Model/categories_new_model.dart';
import 'package:app/Model/news_channel_headlines_model.dart';
import 'package:app/repository/news_repository.dart';

class NewsViewModel{
 final _rep = NewsRepository();
 Future<NewsChannelsHeadlinesModel>  fetchNewChannelHeadlinesApi(String channelName) async{
final response = await _rep.fetchNewChannelHeadlinesApi(channelName);
//repository kw call karke w8 kia
return response;
 }

 Future<CategoriesNewsModel>  fetchCategoriesNewsApi(String category) async{
  final response = await _rep.fetchCategoriesNewsApi(category);
  return response;
 }
}