import 'package:booklyapp/core/utlis/styles.dart';
import 'package:booklyapp/features/home/domain/use_cases/fetch_newest_books_use_case.dart';
import 'package:booklyapp/features/home/presentation/manager/newest_books_cubit/fetch_newest_books_cubit.dart';
import 'package:booklyapp/features/home/presentation/views/widgets/best_saller_list_view.dart';
import 'package:booklyapp/features/home/presentation/views/widgets/custom_app_bar.dart';
import 'package:booklyapp/features/home/presentation/views/widgets/list_view_bloc_builduer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/utlis/function/service_locater.dart';
import '../../../domain/repos/home_repo.dart';
import '../../../domain/use_cases/fetch_featured_books_use_case.dart';
import '../../manager/featured_books_cubit/fetch_featured_books_cubit.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 30, left: 30, top: 50),
                child: CustomAppBar(),
              ),
              BlocProvider(
                create: (context) => FetchFeaturedBooksCubit(
                  featchFeaturedBooksUseCase: FetchFeaturedBooksUseCase(
                    homeRepo: getIt.get<HomeRepo>(),
                  ),
                )..fetchFeaturedBooks(),
                child: ListViewBlocBuilduer(),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 30, left: 30),
                child: Text("Best Saller", style: Styles.textStyle20),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
            child: BlocProvider(
               create: (context) => FetchNewestBooksCubit(
            fetchNewestBooksUseCase: FetchNewestBooksUseCase(
              homeRepo: getIt.get<HomeRepo>(),
            ),
          )..fetchNewstBookList(),
              child: BestSellerListView()),
          ),
        ),
      ],
    );
  }
}
