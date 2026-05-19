import 'package:booklyapp/core/utlis/api_service.dart';
import 'package:booklyapp/core/utlis/constants.dart';
import 'package:booklyapp/core/utlis/function/save_local_data.dart';
import 'package:booklyapp/features/home/data/models/book_model/book_model.dart';
import 'package:booklyapp/features/home/domain/entites/book_entity.dart';

abstract class HomeRemoteDataSource {
  Future<List<BookEntity>> fetchFeaturedBooks();

  Future<List<BookEntity>> fetchNewstedBooks({int pageNumber = 0});
}

class HomeRemoteDataSourceImp extends HomeRemoteDataSource {
  final ApiService apiService;

  HomeRemoteDataSourceImp({required this.apiService});
  @override
  Future<List<BookEntity>> fetchFeaturedBooks() async {
    var data = await apiService.get(ednPoint: "volumes?q=harry");
    List<BookEntity> books = getBooksList(data);
    saveLocalData(books, kFeaturedBox);
    return books;
  }

  @override
  Future<List<BookEntity>> fetchNewstedBooks({int pageNumber = 0}) async {
    var data = await apiService.get(
      ednPoint:
          "volumes?Filtering=free-ebooks&q=programming&startIndex=${pageNumber * 10}",
    );
    List<BookEntity> books = getBooksList(data);
    saveLocalData(books, kNewestdBox);
    return books;
  }

  List<BookEntity> getBooksList(Map<String, dynamic> data) {
    List<BookEntity> books = [];
    for (var bookMap in data['items']) {
      books.add(BookModel.fromJson(bookMap));
    }
    return books;
  }
}
