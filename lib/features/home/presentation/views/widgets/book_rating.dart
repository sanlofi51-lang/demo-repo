import 'package:booklyapp/core/utlis/styles.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class BookRating extends StatelessWidget {
  const BookRating({super.key, required this.bookRating});
  final String bookRating;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(FontAwesomeIcons.solidStar, color: Color(0XFFFFDD4F), size: 18),
        SizedBox(width: 6),

        Text(bookRating, style: Styles.textStyle18),
        SizedBox(width: 6),
        Text(
          "(2452)",
          style: Styles.textStyle14.copyWith(color: Colors.grey.shade300),
        ),
      ],
    );
  }
}
