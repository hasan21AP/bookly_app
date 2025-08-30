import 'package:bookly/core/constants/colors.dart';
import 'package:bookly/core/customs/customs_home.dart';
import 'package:bookly/core/customs/custom_space.dart';
import 'package:bookly/manager/featured_books_cubit/featured_books_cubit.dart';
import 'package:bookly/manager/is_searched_cubit/is_searched_cubit.dart';
import 'package:bookly/manager/newest_books_cubit/newest_books_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            children: [
              BlocBuilder<IsSearchedCubit, IsSearchedState>(
                builder: (context, state) {
                  if (state is IsSearchedOff || state is IsSearchedInitial) {
                    return CustomAppBar(
                      searchOnTap: () {
                        context.read<IsSearchedCubit>().searchOnTap();
                      },
                    );
                  } else {
                    return CustomTextField(
                      onEditingComplete: () {
                        context.read<IsSearchedCubit>().onEditingComplete();
                      },
                      onTapOutside: (event) {
                        context.read<IsSearchedCubit>().onTapOutSide();
                      },
                    );
                  }
                },
              ),
              VerticalSpace(value: 3),
              BlocBuilder<FeaturedBooksCubit, FeaturedBooksState>(
                builder: (context, state) {
                  if (state is FeaturedBooksSuccess) {
                    return CustomListBooksHorizontal(state: state);
                  } else if (state is FeaturedBooksFailure) {
                    return Text(state.errorMessage);
                  } else {
                    return Center(
                      child: CircularProgressIndicator(
                        color: AppColors.secondColor,
                      ),
                    );
                  }
                },
              ),
              VerticalSpace(value: 5),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      'Best Sellers',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SliverToBoxAdapter(
          child: BlocBuilder<NewestBooksCubit, NewestBooksState>(
            builder: (context, state) {
              if (state is NewestBooksSuccess) {
                return CustomNewestListVerticalBooks(newestBooksState: state);
              } else if (state is NewestBooksFailure) {
                return Text(state.errorMessage);
              } else {
                return Center(
                  child: CircularProgressIndicator(
                    color: AppColors.secondColor,
                  ),
                );
              }
            },
          ),
        ),
      ],
    );
  }
}
