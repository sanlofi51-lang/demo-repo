import 'package:hive/hive.dart';
part 'book_entity.g.dart';
@HiveType(typeId: 0)
class BookEntity {
  const BookEntity({
    @HiveField(0) required this.authorName,
    @HiveField(1) required this.image,
    @HiveField(2) required this.title,
    @HiveField(3) required this.price,
    @HiveField(4) required this.rating,
    @HiveField(5) required this.bookId,
  });
  final String? bookId;
  final String? image;
  final String? title;
  final String? authorName;
  final num? price;
  final num? rating;
}
