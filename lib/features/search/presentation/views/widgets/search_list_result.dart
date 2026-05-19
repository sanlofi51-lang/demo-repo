import 'package:flutter/material.dart';

class SearchListResult extends StatelessWidget {
  const SearchListResult({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: BouncingScrollPhysics(),

      padding: EdgeInsets.zero,
      itemCount: 23,
      itemBuilder: (context, index) => Padding(
        padding: const EdgeInsets.only(top: 20, bottom: 16),
        child: Container(),
      ),
    );
  }
}
