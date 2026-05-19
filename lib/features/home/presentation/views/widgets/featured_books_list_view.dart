import 'package:booklyapp/features/home/domain/entites/book_entity.dart';
import 'package:booklyapp/features/home/presentation/views/widgets/custom_book_image.dart';
import 'package:flutter/material.dart';

class FeaturedBooksListView extends StatelessWidget {
  const FeaturedBooksListView({
    super.key,
    required this.counter,
    required this.books,
  });
  final int counter;
  final List<BookEntity> books;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 30, bottom: 30),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.3,
        child: ListView.builder(
          clipBehavior: Clip.none,
          physics: BouncingScrollPhysics(),
          scrollDirection: Axis.horizontal,
          itemCount: counter,
          itemBuilder: (context, index) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: CustomBookImage(linkImage: books[index].image ?? "NoLink"),
          ),
        ),
      ),
    );
  }
}
