import 'package:booklyapp/core/utlis/styles.dart';
import 'package:booklyapp/features/home/presentation/views/widgets/book_rating.dart';
import 'package:booklyapp/features/home/presentation/views/widgets/custom_app_bar_books_detials.dart';
import 'package:booklyapp/features/home/presentation/views/widgets/custom_book_image.dart';
import 'package:booklyapp/features/home/presentation/views/widgets/custom_button_book_details.dart';
import 'package:booklyapp/features/home/presentation/views/widgets/similar_book_list_view.dart';
import 'package:flutter/material.dart';

class BookDetailsViewBody extends StatelessWidget {
  const BookDetailsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 20),
      child: CustomScrollView(
        slivers: [
          SliverFillRemaining(
            hasScrollBody: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CustomAppBarBookDetailes(),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: width * 0.2,
                    vertical: 36,
                  ),
                  child: CustomBookImage(linkImage: ""),
                ),
                Center(
                  child: Text("The Jungle Book", style: Styles.textStyle30),
                ),
                const SizedBox(height: 12),
                Center(
                  child: Text(
                    "Rudyard Kipling",
                    style: Styles.textStyle18.copyWith(
                      color: Colors.grey.shade400,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                const BookRating(bookRating: ""),
                const SizedBox(height: 38),
                const CustomButtonBookDetails(),
                const Expanded(child: SizedBox(height: 100)),
                Text("You can also like", style: Styles.textStyle14),
                const SimilarBookListView(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
