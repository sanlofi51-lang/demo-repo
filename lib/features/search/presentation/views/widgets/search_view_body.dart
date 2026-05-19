import 'package:booklyapp/core/utlis/styles.dart';
import 'package:booklyapp/features/search/presentation/views/widgets/custom_search_text_field.dart';
import 'package:booklyapp/features/search/presentation/views/widgets/search_list_result.dart';
import 'package:flutter/material.dart';

class SearchViewBody extends StatelessWidget {
  const SearchViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomSearchTextField(),
          const SizedBox(height: 10),
          Text("Search Result", style: Styles.textStyle18),
          const SizedBox(height: 10),
          Expanded(child: SearchListResult()),
        ],
      ),
    );
  }
}
