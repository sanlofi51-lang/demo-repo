import 'package:booklyapp/core/errors/failures.dart';
import 'package:dartz/dartz.dart';

abstract class UseCase<T, parm> {
  Future<Either<Failure, T>> call([parm parm]);
}
