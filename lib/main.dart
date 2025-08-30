import 'package:bookly/core/utils/setup_locater.dart';
import 'package:bookly/core/utils/size_config.dart';
import 'package:bookly/core/utils/routes.dart';
import 'package:bookly/data/repos/home_repo_impl.dart';
import 'package:bookly/manager/featured_books_cubit/featured_books_cubit.dart';
import 'package:bookly/manager/is_searched_cubit/is_searched_cubit.dart';
import 'package:bookly/manager/newest_books_cubit/newest_books_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/constants/colors.dart';

void main() {
  setupServicesLocator();
  runApp(const Bookly());
}

class Bookly extends StatelessWidget {
  const Bookly({super.key});
  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) {
            return FeaturedBooksCubit(getIt.get<HomeRepoImpl>())
              ..fetchFeaturedtBooks();
          },
        ),
        BlocProvider(
          create: (context) {
            return NewestBooksCubit(getIt.get<HomeRepoImpl>())
              ..fetchNewestBooks();
          },
        ),
        BlocProvider(
          create: (context) {
            return IsSearchedCubit();
          },
        ),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: AppColors.mainColor,
          appBarTheme: AppBarTheme(backgroundColor: AppColors.mainColor),
        ),
        routerConfig: Routes.routes,
      ),
    );
  }
}
