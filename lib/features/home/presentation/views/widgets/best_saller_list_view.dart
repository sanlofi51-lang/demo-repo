import 'package:booklyapp/features/home/presentation/manager/newest_books_cubit/fetch_newest_books_cubit.dart';
import 'package:booklyapp/features/home/presentation/views/widgets/best_saller_list_view_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BestSellerListView extends StatelessWidget {
  const BestSellerListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FetchNewestBooksCubit, FetchNewestBooksState>(
      builder: (context, state) {
        if (state is FetchNewestBooksSuccsfly) {
          return ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            itemCount: state.books.length,
            itemBuilder: (context, index) => Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: BestSellerListViewItem(bookModel: state.books[index]),
            ),
          );
        } else if (state is FetchNewestBooksFailure) {
          return Center(child: Text(state.errMsg));
        } else if (state is FetchNewestBooksLoading) {
          return Center(child: CircularProgressIndicator());
        } else {
          return Center(child: Text('data'));
        }
      },
    );
  }
}
