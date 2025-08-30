import 'package:bookly/core/constants/colors.dart';
import 'package:bookly/core/constants/fonts.dart';
import 'package:bookly/core/constants/images.dart';
import 'package:bookly/core/constants/routes_names.dart';
import 'package:bookly/core/constants/styles.dart';
import 'package:bookly/core/customs/custom_space.dart';
import 'package:bookly/core/utils/size_config.dart';
import 'package:bookly/manager/featured_books_cubit/featured_books_cubit.dart';
import 'package:bookly/manager/newest_books_cubit/newest_books_cubit.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key, this.searchOnTap});

  final void Function()? searchOnTap;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset(AppImages.logo, height: 50, width: 100),
          GestureDetector(
            onTap: searchOnTap,
            child: Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: Icon(
                FontAwesomeIcons.magnifyingGlass,
                color: AppColors.secondColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class BookCardHome extends StatelessWidget {
  const BookCardHome({super.key, this.onTap, required this.image});

  final void Function()? onTap;
  final String image;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(right: 15),
        width: SizeConfig.screenWidth! * 0.3,
        height: SizeConfig.screenHeight! * 0.25,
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

class BookCardSell extends StatelessWidget {
  const BookCardSell({
    super.key,
    required this.onPressed,
    this.onTap,
    required this.image,
    required this.title,
    required this.auther,
    required this.price,
    required this.count,
    required this.favoriteIcon,
  });

  final void Function() onPressed;
  final void Function()? onTap;
  final String image;
  final String title;
  final String auther;
  final String price;
  final String count;
  final Widget? favoriteIcon;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.mainColor,
      shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(10)),
      child: Row(
        children: [
          GestureDetector(
            onTap: onTap,
            child: Container(
              margin: EdgeInsets.only(right: 30, bottom: 10),
              width: SizeConfig.screenWidth! * 0.2,
              height: SizeConfig.screenHeight! * 0.15,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: CachedNetworkImage(
                  imageUrl: image,
                  height: SizeConfig.screenHeight! * 0.2,
                  width: SizeConfig.screenWidth! * 0.3,
                  fit: BoxFit.fill,
                  placeholder: (context, url) => Shimmer.fromColors(
                    baseColor: AppColors.secondColor,
                    highlightColor: AppColors.thirdColor,
                    child: Container(
                      margin: EdgeInsets.only(right: 15),
                      width: SizeConfig.screenWidth! * 0.3,
                      height: SizeConfig.screenHeight! * 0.25,
                    ),
                  ),
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                ),
              ),
            ),
          ),
          SizedBox(
            width: SizeConfig.screenWidth! * 0.6,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppStyles.titleLarge,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                Opacity(
                  opacity: .7,
                  child: Text(
                    auther,
                    style: AppStyles.titleSmall.copyWith(
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(price, style: AppStyles.price),
                    Row(
                      children: [
                        GestureDetector(onTap: onPressed, child: favoriteIcon),
                        HorizanintalSpace(value: 1.5),
                        Text(count, style: AppStyles.titleSmall),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CustomSolidStarIcon extends StatelessWidget {
  const CustomSolidStarIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Icon(
      FontAwesomeIcons.solidStar,
      color: AppColors.starColor,
      size: SizeConfig.defaultSize! * 2,
    );
  }
}

class CustomOutLinedStarIcon extends StatelessWidget {
  const CustomOutLinedStarIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Icon(
      FontAwesomeIcons.star,
      color: AppColors.starColor,
      size: SizeConfig.defaultSize! * 2,
    );
  }
}

class CustomTextField extends StatelessWidget {
  const CustomTextField({super.key, this.onEditingComplete, this.onTapOutside});

  final void Function()? onEditingComplete;
  final void Function(PointerDownEvent)? onTapOutside;

  @override
  Widget build(BuildContext context) {
    return TextField(
      onEditingComplete: onEditingComplete,
      onTapOutside: onTapOutside,
      autofocus: true,
      style: AppStyles.labelSmall,
      decoration: InputDecoration(
        suffixIcon: Icon(FontAwesomeIcons.magnifyingGlass),
        suffixIconColor: AppColors.secondColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide.none,
        ),
        hintText: 'Search for a book, author, or keyword',
        hintStyle: AppStyles.titleSmall.copyWith(fontFamily: AppFonts.preview),
      ),
    );
  }
}

class CustomListBooksHorizontal extends StatelessWidget {
  const CustomListBooksHorizontal({super.key, required this.state});
  final FeaturedBooksSuccess state;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: SizeConfig.screenWidth! * 0.9,
      height: SizeConfig.screenHeight! * 0.25,
      child: ListView.builder(
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemCount: state.books.length,
        itemBuilder: (context, index) {
          return BookCardHome(
            image:
                '${state.books[index].volumeInfo!.imageLinks!.smallThumbnail}',
            onTap: () {
              GoRouter.of(context).push(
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

class CustomNewestListVerticalBooks extends StatelessWidget {
  const CustomNewestListVerticalBooks({
    super.key,
    required this.newestBooksState,
  });
  final NewestBooksSuccess newestBooksState;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 15),
      child: ListView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemCount: newestBooksState.books.length,
        itemBuilder: (context, index) {
          return BookCardSell(
            title: newestBooksState.books[index].volumeInfo?.title ?? '',
            auther: newestBooksState.books[index].volumeInfo?.authors?[0] ?? '',
            count:
                newestBooksState.books[index].volumeInfo?.pageCount
                    .toString() ??
                '',
            price: 'Free',
            image:
                '${newestBooksState.books[index].volumeInfo!.imageLinks!.smallThumbnail}',
            onTap: () {
              GoRouter.of(context).push(
                AppRoutesNames.booksDetailsRoute,
                extra: newestBooksState.books[index],
              );
            },
            favoriteIcon:
                newestBooksState.books[index].volumeInfo!.isFavorite ||
                    newestBooksState.books[index].volumeInfo!.isFavorite ==
                        false
                ? const CustomOutLinedStarIcon()
                : const CustomSolidStarIcon(),
            onPressed: () {
              context.read<NewestBooksCubit>().isFavoriteOnTap(
                newestBooksState.books[index].volumeInfo!.isFavorite,
              );
            },
          );
        },
      ),
    );
  }
}
