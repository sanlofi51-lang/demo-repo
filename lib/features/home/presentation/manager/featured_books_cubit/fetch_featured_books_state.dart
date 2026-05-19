part of 'fetch_featured_books_cubit.dart';

sealed class FetchFeaturedBooksState extends Equatable {
  const FetchFeaturedBooksState();

  @override
  List<Object> get props => [];
}

final class FetchFeaturedBooksInitial extends FetchFeaturedBooksState {}

final class FetchFeaturedBooksLoading extends FetchFeaturedBooksState {}

final class FetchFeaturedBooksError extends FetchFeaturedBooksState {
  final String errMsg;

  const FetchFeaturedBooksError({required this.errMsg});
}

final class FetchFeaturedBooksSuccesfly extends FetchFeaturedBooksState {
  final List<BookEntity> books;

  const FetchFeaturedBooksSuccesfly({required this.books});
}
