import 'package:booklyapp/features/home/presentation/views/book_details_view.dart';
import 'package:booklyapp/features/home/presentation/views/home_view.dart';
import 'package:booklyapp/features/search/presentation/views/search_views.dart';
import 'package:booklyapp/features/splash/presentation/views/splash_view.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouters {
  static CustomTransitionPage buildSlideTransitionPage(Widget child) {
    return CustomTransitionPage(
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final tween = Tween<Offset>(
          begin: const Offset(1, 0),
          end: Offset.zero,
        ).chain(CurveTween(curve: Curves.easeInOut));

        return SlideTransition(position: animation.drive(tween), child: child);
      },
    );
  }

  static final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        pageBuilder: (context, state) {
          return buildSlideTransitionPage(SplashView());
        },
      ),

      GoRoute(
        path: '/home',
        pageBuilder: (context, state) {
          return buildSlideTransitionPage(HomeView());
        },
      ),

      GoRoute(
        path: '/home/bookdetails',
        pageBuilder: (context, state) {
          return buildSlideTransitionPage(
            BookDetailsView(),
          );
        },
      ),

      GoRoute(
        path: '/home/searchview',
        pageBuilder: (context, state) {
          return buildSlideTransitionPage(SearchViews());
        },
      ),
    ],
  );
}
