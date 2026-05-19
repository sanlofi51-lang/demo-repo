import 'package:booklyapp/core/utlis/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 15, left: 15, top: 0, bottom: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SvgPicture.asset(AssetsData.logo, height: 30, width: 130),
          IconButton(
            onPressed: () {
              GoRouter.of(context).push("/home/searchview");
            },
            icon: Icon(FontAwesomeIcons.magnifyingGlass, size: 28),
          ),
        ],
      ),
    );
  }
}
