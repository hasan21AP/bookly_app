import 'package:bookly/core/constants/colors.dart';
import 'package:bookly/core/constants/routes_names.dart';
import 'package:bookly/core/constants/styles.dart';
import 'package:bookly/core/customs/custom_space.dart';
import 'package:bookly/core/utils/size_config.dart';
import 'package:bookly/manager/similar_books_cubit.dart/similar_books_cubit.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';

class CustomDetailsAppBar extends StatelessWidget {
  const CustomDetailsAppBar({super.key, this.closeOnTap, this.cartOnTap});

  final void Function()? closeOnTap;
  final void Function()? cartOnTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: closeOnTap,
            child: Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: Icon(FontAwesomeIcons.xmark, color: AppColors.secondColor),
            ),
          ),
          GestureDetector(
            onTap: cartOnTap,
            child: Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: Icon(
                FontAwesomeIcons.cartShopping,
                color: AppColors.secondColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class BookDetailsCover extends StatelessWidget {
  const BookDetailsCover({super.key, required this.image});

  final String image;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 30, bottom: 10),
      width: SizeConfig.screenWidth! * 0.35,
      height: SizeConfig.screenHeight! * 0.28,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: CachedNetworkImage(
          imageUrl: image,
          fit: BoxFit.fill,
          placeholder: (context, url) => const Center(
            child: CircularProgressIndicator(color: AppColors.secondColor),
          ),
          errorWidget: (context, url, error) => const Icon(Icons.error),
        ),
      ),
    );
  }
}

class BookInformation extends StatelessWidget {
  const BookInformation({super.key, this.title, this.auther, this.count});

  final String? title;
  final String? auther;
  final String? count;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 20.0),
      child: Column(
        children: [
          Text(
            title ?? '',
            textAlign: TextAlign.center,
            style: AppStyles.titleLarge.copyWith(
              fontSize: SizeConfig.defaultSize! * 2,
            ),
            maxLines: 2,
          ),
          Opacity(
            opacity: .7,
            child: Text(
              auther ?? '',
              style: AppStyles.titleSmall.copyWith(fontStyle: FontStyle.italic),
            ),
          ),
          VerticalSpace(value: 1),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () {},
                child: Icon(
                  FontAwesomeIcons.solidStar,
                  color: AppColors.starColor,
                  size: SizeConfig.defaultSize! * 1.2,
                ),
              ),
              HorizanintalSpace(value: 1),
              Text(count ?? '', style: AppStyles.titleSmall),
            ],
          ),
        ],
      ),
    );
  }
}

class BookCardDetails extends StatelessWidget {
  const BookCardDetails({super.key, this.onTap, required this.image});

  final void Function()? onTap;
  final String image;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(right: 15),
        width: SizeConfig.screenWidth! * 0.2,
        height: SizeConfig.screenHeight! * 0.1,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: CachedNetworkImage(
            imageUrl: image,
            height: SizeConfig.screenHeight! * 0.2,
            width: SizeConfig.screenWidth! * 0.3,
            fit: BoxFit.fill,
            placeholder: (context, url) => const Center(
              child: CircularProgressIndicator(color: AppColors.secondColor),
            ),
            errorWidget: (context, url, error) => const Icon(Icons.error),
          ),
        ),
      ),
    );
  }
}

class CustomButton extends StatelessWidget {
  const CustomButton({super.key, this.priceOnTap, this.previewOnTap});

  final void Function()? priceOnTap;
  final void Function()? previewOnTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          margin: EdgeInsets.only(left: 30),
          width: SizeConfig.screenWidth! * 0.4,
          height: SizeConfig.screenHeight! * 0.05,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.horizontal(left: Radius.circular(15)),
            color: AppColors.secondColor,
          ),
          child: GestureDetector(
            onTap: priceOnTap,
            child: Center(
              child: RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'Free',
                      style: AppStyles.price.copyWith(
                        color: AppColors.blackColor,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        Container(
          margin: EdgeInsets.only(right: 30),
          width: SizeConfig.screenWidth! * 0.4,
          height: SizeConfig.screenHeight! * 0.05,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.horizontal(right: Radius.circular(15)),
            color: AppColors.previewColor,
          ),
          child: GestureDetector(
            onTap: previewOnTap,
            child: Center(
              child: Text('Free preview', style: AppStyles.preview),
            ),
          ),
        ),
      ],
    );
  }
}

class SimilarBooksList extends StatelessWidget {
  const SimilarBooksList({super.key, required this.state});

  final SimilarBooksSuccess state;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: SizeConfig.screenHeight! * 0.15,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 5,
        itemBuilder: (context, index) {
          return BookCardDetails(
            image:
                '${state.books[index].volumeInfo!.imageLinks!.smallThumbnail}',
            onTap: () {
              GoRouter.of(context).pushReplacement(
                AppRoutesNames.booksDetailsRoute,
                extra: state.books[index],
              );
            },
          );
        },
      ),
    );
  }
}
