import 'package:booklyapp/core/errors/failures.dart';
import 'package:booklyapp/core/use_cases/use_case.dart';
import 'package:booklyapp/features/home/domain/repos/home_repo.dart';
import 'package:booklyapp/features/home/domain/entites/book_entity.dart';
import 'package:dartz/dartz.dart';

class FetchNewestBooksUseCase extends UseCase<List<BookEntity>, int> {
  final HomeRepo homeRepo;

  FetchNewestBooksUseCase({required this.homeRepo});

  @override
  Future<Either<Failure, List<BookEntity>>> call([int parm=0]) async {
    return await homeRepo.fetchNewstedBooks(pageNumber:parm );
  }
}
