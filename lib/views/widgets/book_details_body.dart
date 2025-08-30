import 'dart:developer';

import 'package:bookly/core/constants/colors.dart';
import 'package:bookly/core/constants/styles.dart';
import 'package:bookly/core/customs/custom_book_details.dart';
import 'package:bookly/core/customs/custom_space.dart';
import 'package:bookly/core/functions/open_link.dart';
import 'package:bookly/core/utils/size_config.dart';
import 'package:bookly/data/models/book_model/item.dart';
import 'package:bookly/manager/similar_books_cubit.dart/similar_books_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class BookDetailsBody extends StatelessWidget {
  const BookDetailsBody({super.key, required this.book});

  final Item book;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        VerticalSpace(value: 2),
        CustomDetailsAppBar(closeOnTap: () => context.pop(), cartOnTap: () {}),
        VerticalSpace(value: 5),
        BookDetailsCover(image: book.volumeInfo!.imageLinks!.thumbnail!),
        VerticalSpace(value: 3),
        BookInformation(
          title: book.volumeInfo?.title,
          auther: book.volumeInfo?.authors?[0],
          count: book.volumeInfo?.pageCount.toString(),
        ),
        VerticalSpace(value: 5),
        CustomButton(
          priceOnTap: () {},
          previewOnTap: () async {
            log('message: ${book.volumeInfo!.previewLink!}');
            await openLink(book.volumeInfo!.previewLink!);
          },
        ),
        VerticalSpace(value: 6),
        Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'You can also like',
                  style: AppStyles.titleSmall.copyWith(
                    color: AppColors.secondColor,
                    fontSize: SizeConfig.defaultSize! * 1.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              VerticalSpace(value: 1.5),
              BlocBuilder<SimilarBooksCubit, SimilarBooksState>(
                builder: (context, state) {
                  if (state is SimilarBooksSuccess) {
                    return SimilarBooksList(state: state);
                  } else if (state is SimilarBooksFailure) {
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
            ],
          ),
        ),
      ],
    );
  }
}
