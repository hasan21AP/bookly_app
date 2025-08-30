import 'package:bookly/core/constants/routes_names.dart';
import 'package:bookly/core/utils/setup_locater.dart';
import 'package:bookly/data/models/book_model/item.dart';
import 'package:bookly/data/repos/home_repo_impl.dart';
import 'package:bookly/manager/similar_books_cubit.dart/similar_books_cubit.dart';
import 'package:bookly/views/screens/book_details_view.dart';
import 'package:bookly/views/screens/home_view.dart';
import 'package:bookly/views/screens/splash_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

abstract class Routes {
  static final routes = GoRouter(
    routes: [
      GoRoute(
        path: AppRoutesNames.initialRoute,
        builder: (context, state) => const SplashView(),
      ),
      GoRoute(
        path: AppRoutesNames.homeRoute,
        builder: (context, state) => const HomeView(),
      ),
      GoRoute(
        path: AppRoutesNames.booksDetailsRoute,
        builder: (context, state) => BlocProvider(
          create: (context) => SimilarBooksCubit(getIt.get<HomeRepoImpl>()),
          child: BookDetailsView(book: state.extra as Item),
        ),
      ),
    ],
  );
}
