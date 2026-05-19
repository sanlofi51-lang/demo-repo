import 'package:booklyapp/core/widgets/custom_error_widget.dart';
import 'package:booklyapp/core/widgets/custom_loading.dart';
import 'package:booklyapp/features/home/domain/entites/book_entity.dart';
import 'package:booklyapp/features/home/presentation/views/widgets/book_rating.dart';
import 'package:flutter/material.dart';
import 'package:booklyapp/core/utlis/styles.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';

class BestSellerListViewItem extends StatelessWidget {
  const BestSellerListViewItem({super.key, required this.bookModel});
  final BookEntity bookModel;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        GoRouter.of(context).push("/home/bookdetails");
      },
      child: SizedBox(
        height: 150,
        child: Row(
          children: [
            AspectRatio(
              aspectRatio: 2.6 / 4,
              child: CachedNetworkImage(
                height: 100,
                fit: BoxFit.cover,
                placeholder: (context, url) => CustomLoadingLoadingIndicator(),
                imageUrl: bookModel.image?? " ",
                errorWidget: (context, url, error) =>
                    CustomErrorWidget(errmsg: "NoLoading"),
              ),
            ),
            const SizedBox(width: 30),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width * .5,
                    child: Text(
                      bookModel.title?? "title",

                      overflow: TextOverflow.ellipsis,

                      maxLines: 2,
                      style: Styles.textStyle20,
                    ),
                  ),
                  SizedBox(height: 7),
                  Text(
                   bookModel.authorName?[0] ?? "",
                  ),
                  SizedBox(height: 7),

                  Row(
                    children: [
                      Text(
                        (bookModel.price ?? 0).toString(),
                        style: Styles.textStyle20.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: 25,
                        ),
                      ),
                      Spacer(),
                      BookRating(bookRating: (3.3).toString()),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
