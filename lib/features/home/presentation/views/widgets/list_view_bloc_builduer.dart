import 'package:booklyapp/features/home/presentation/manager/featured_books_cubit/fetch_featured_books_cubit.dart';
import 'package:booklyapp/features/home/presentation/views/widgets/featured_books_list_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ListViewBlocBuilduer extends StatelessWidget {
  const ListViewBlocBuilduer({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FetchFeaturedBooksCubit, FetchFeaturedBooksState>(
      builder: (context, state) {
        if (state is FetchFeaturedBooksSuccesfly) {
          return FeaturedBooksListView(
            counter: state.books.length,
            books: state.books,
          );
        } else if (state is FetchFeaturedBooksError) {
          return Center(child: Text(state.errMsg));
        } else if (state is FetchFeaturedBooksLoading) {
          return Center(child: CircularProgressIndicator());
        } else {
          return Center(child: Text("data"));
        }
      },
    );
  }
}
