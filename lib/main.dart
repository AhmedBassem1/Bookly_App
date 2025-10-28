import 'package:bookly_app/Features/Home/data/Repos/home_repo_impl.dart';
import 'package:bookly_app/Features/Home/presentation/manger/Feature%20books%20cubit/feature_books_cubit.dart';
import 'package:bookly_app/Features/Home/presentation/manger/Newest%20books/newest_books_cubit.dart';
import 'package:bookly_app/constants.dart';
import 'package:bookly_app/core/utils/app_router.dart';
import 'package:bookly_app/core/utils/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  setupServiceLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) =>FeatureBooksCubit(getIt.get<HomeRepoImpl>())..fetchFeaturedBooks()),
        BlocProvider(create: (context) =>NewestBooksCubit(getIt.get<HomeRepoImpl>())..fetchNewestBooks()),

      ],
      child: MaterialApp.router(
        routerConfig: AppRouter.router,
        title: 'Bookly App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark().copyWith(scaffoldBackgroundColor: kPrimaryColor,
        textTheme: GoogleFonts.montserratTextTheme(ThemeData.dark().textTheme)),
      ),
    );
  }
}

