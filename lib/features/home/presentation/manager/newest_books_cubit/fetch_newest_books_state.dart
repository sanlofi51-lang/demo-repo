part of 'fetch_newest_books_cubit.dart';

sealed class FetchNewestBooksState extends Equatable {
  const FetchNewestBooksState();

  @override
  List<Object> get props => [];
}

final class FetchNewestBooksInitial extends FetchNewestBooksState {}

final class FetchNewestBooksLoading extends FetchNewestBooksState {}

final class FetchNewestBooksFailure extends FetchNewestBooksState {
  final String errMsg;

  const FetchNewestBooksFailure({required this.errMsg});
}

final class FetchNewestBooksSuccsfly extends FetchNewestBooksState {
  final List<BookEntity> books;

  const FetchNewestBooksSuccsfly({required this.books});
}
