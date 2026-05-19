import 'package:booklyapp/core/utlis/api_service.dart';
import 'package:booklyapp/features/home/data/data_sources/home_local_data_source.dart';
import 'package:booklyapp/features/home/data/data_sources/home_remote_data_source.dart';
import 'package:booklyapp/features/home/data/repos/home_repo_impl.dart';
import 'package:booklyapp/features/home/domain/repos/home_repo.dart';

import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setup() {
  getIt.registerSingleton<ApiService>(
    ApiService(
      dio: Dio(),
    ),
  );

  getIt.registerSingleton<HomeLocalDataSource>(
    HomeLocalDataSourceImpl(),
  );

  getIt.registerSingleton<HomeRemoteDataSource>(
    HomeRemoteDataSourceImp(
      apiService: getIt<ApiService>(),
    ),
  );

  getIt.registerSingleton<HomeRepo>(
    HomeRepoImpl(
      homeLocalDataSource:
          getIt<HomeLocalDataSource>(),

      homeRemoteDataSource:
          getIt<HomeRemoteDataSource>(),
    ),
  );
}