import 'package:booklyapp/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';

class CustomButtonBookDetails extends StatelessWidget {
  const CustomButtonBookDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomButton(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(16),
              topLeft: Radius.circular(16),
            ),
            color: Colors.white,
            textColor: Colors.black,
            title: "19,99 \$",
          ),

          CustomButton(
            borderRadius: BorderRadius.only(
              bottomRight: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
            color: Color(0xffEF8262),
            textColor: Colors.white,
            title: "Free preview ",
          ),
        ],
      ),
    );
  }
}
