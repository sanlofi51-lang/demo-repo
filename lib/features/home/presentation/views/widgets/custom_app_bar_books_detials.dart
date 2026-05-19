import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';

class CustomAppBarBookDetailes extends StatelessWidget {
  const CustomAppBarBookDetailes({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () {
            GoRouter.of(context).pop();
          },
          icon: HugeIcon(icon: HugeIcons.strokeRoundedArrowLeft01),
        ),
        Spacer(),
        IconButton(
          onPressed: () {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('Fail')));
          },
          icon: HugeIcon(icon: HugeIcons.strokeRoundedShoppingCart02),
        ),
      ],
    );
  }
}
