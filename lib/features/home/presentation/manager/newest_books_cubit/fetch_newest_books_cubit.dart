import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:booklyapp/features/home/domain/entites/book_entity.dart';
import 'package:equatable/equatable.dart';

import '../../../domain/use_cases/fetch_newest_books_use_case.dart';

part 'fetch_newest_books_state.dart';

class FetchNewestBooksCubit extends Cubit<FetchNewestBooksState> {
  FetchNewestBooksCubit({required this.fetchNewestBooksUseCase})
    : super(FetchNewestBooksInitial());
  final FetchNewestBooksUseCase fetchNewestBooksUseCase;
  Future<void> fetchNewstBookList({int pageNumber=0 }) async {
    emit(FetchNewestBooksLoading());
    var result = await fetchNewestBooksUseCase.call( pageNumber);
    result.fold(
      (e) {
        emit(FetchNewestBooksFailure(errMsg: e.errMessage));
      },
      (s) {
        emit(FetchNewestBooksSuccsfly(books: s));
      },
    );
  }
}
