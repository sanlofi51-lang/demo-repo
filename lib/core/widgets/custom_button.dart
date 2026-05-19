import 'package:booklyapp/core/utlis/styles.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    required this.color,
    super.key,
    required this.title,
    required this.borderRadius,
    required this.textColor,
  });
  final Color color;
  final String title;
  final Color textColor;
  final BorderRadius borderRadius;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: () {},
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 18, horizontal: 30),
          decoration: BoxDecoration(color: color, borderRadius: borderRadius),

          child: Center(
            child: Text(
              title,
              style: Styles.textStyle18.copyWith(
                color: textColor,
                fontWeight: FontWeight.w800,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ),
    );
  }
}
