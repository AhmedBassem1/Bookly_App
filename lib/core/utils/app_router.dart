import 'package:bookly_app/Features/Home/data/Models/Book_model.dart';
import 'package:bookly_app/Features/Home/data/Repos/home_repo_impl.dart';
import 'package:bookly_app/Features/Home/presentation/manger/Similar%20Books%20Cubit/similar_books_cubit.dart';
import 'package:bookly_app/Features/Home/presentation/view/home_details_view.dart';
import 'package:bookly_app/Features/Home/presentation/view/home_view.dart';
import 'package:bookly_app/Features/Splash/presentation/view/splash_view.dart';
import 'package:bookly_app/core/utils/service_locator.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouter {

  static const kHomeView = '/HomeView';
  static const kHomeDetailsView = '/HomeDetailsView';

  static final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => SplashView(),
      ),
      GoRoute(
        path: kHomeView,
        builder: (context, state) => HomeView(),
      ),
      GoRoute(
        path: kHomeDetailsView,
        builder: (context, state) =>
            BlocProvider(
              create: (context) => SimilarBooksCubit(getIt.get<HomeRepoImpl>()),
              child: HomeDetailsView(bookModel: state.extra as BookModel,),
            ),
      ),
    ],
  );
}