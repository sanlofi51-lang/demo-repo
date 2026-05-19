import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:booklyapp/features/home/domain/entites/book_entity.dart';
import 'package:booklyapp/features/home/domain/use_cases/fetch_featured_books_use_case.dart';
import 'package:equatable/equatable.dart';

part 'fetch_featured_books_state.dart';

class FetchFeaturedBooksCubit extends Cubit<FetchFeaturedBooksState> {
  FetchFeaturedBooksCubit({required this.featchFeaturedBooksUseCase})
    : super(FetchFeaturedBooksInitial());
  final FetchFeaturedBooksUseCase featchFeaturedBooksUseCase;
  Future<void> fetchFeaturedBooks() async {
    emit(FetchFeaturedBooksLoading());
    var result = await featchFeaturedBooksUseCase.call();
    result.fold(
      (fail) {
        emit(FetchFeaturedBooksError(errMsg: fail.errMessage));
      },
      (succes) {
        emit(FetchFeaturedBooksSuccesfly(books: succes));
      },
    );
  }
}
