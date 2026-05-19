import 'package:booklyapp/features/home/domain/entites/book_entity.dart';
import 'package:hive_flutter/adapters.dart';

void saveLocalData(List<BookEntity> books, String booksName) {
  var box = Hive.box<BookEntity>(booksName);
  box.addAll(books);
}
