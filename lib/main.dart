import 'package:booklyapp/core/utlis/app_router.dart';
import 'package:booklyapp/core/utlis/constants.dart';
import 'package:booklyapp/core/utlis/function/service_locater.dart';
import 'package:booklyapp/core/utlis/function/simple_bloc_observer.dart';
import 'package:booklyapp/features/home/domain/entites/book_entity.dart';


import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_flutter/adapters.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  setup();
  Hive.registerAdapter(BookEntityAdapter());
  await Future.wait([
    Hive.openBox<BookEntity>(kFeaturedBox),
    Hive.openBox<BookEntity>(kNewestdBox),
  ]);
  Bloc.observer = SimpleBlocObserver();
  runApp(const BooklyApp());
}

class BooklyApp extends StatelessWidget {
  const BooklyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: AppRouters.router,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: kPrimryColor,
        textTheme: GoogleFonts.montserratTextTheme(
          ThemeData.dark().textTheme,
        ),
      ),
      debugShowCheckedModeBanner: false,
      title: 'BooklyApp Demo',
    );
  }
}
