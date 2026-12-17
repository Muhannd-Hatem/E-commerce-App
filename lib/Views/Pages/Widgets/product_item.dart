import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_app/Views/Pages/View_models/home_cubit/home_cubit.dart';
import 'package:ecommerce_app/models/product_item_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductItem extends StatelessWidget {
  final ProductItemModel product;

  const ProductItem({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final homecubit = BlocProvider.of<HomeCubit>(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Stack(
            children: [
              SizedBox(
                width: double.infinity,
                height: 180,
                child: CachedNetworkImage(
                  imageUrl: product.imgUrl,
                  fit: BoxFit.cover,
                  placeholder: (context, url) =>
                      Center(child: CircularProgressIndicator()),
                  errorWidget: (context, url, error) =>
                      Icon(Icons.error, color: Colors.red),
                ),
              ),

              Positioned(
                top: 10,
                right: 10,
                child: Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade600.withValues(alpha: 0.7),
                    shape: BoxShape.circle,
                  ),
                  child: BlocBuilder<HomeCubit, HomeState>(
                    bloc: homecubit,
                    buildWhen: (previous, current) =>
                        (current is setFavoriteSuccess &&
                            current.productId == product.id) ||
                        (current is setFavoriteError) ||
                        (current is setFavoriteLoading &&
                            current.productId == product.id),
                    builder: (context, state) {
                      if (state is setFavoriteLoading) {
                        return Center(
                          child: CircularProgressIndicator.adaptive(),
                        );
                      } else if (state is setFavoriteError) {
                        return Center(child: Icon(Icons.error));
                      } else if (state is setFavoriteSuccess) {
                        return state.isFavorite
                            ? InkWell(
                                onTap: () async =>
                                    await homecubit.setFavorite(product),
                                child: const Icon(
                                  Icons.favorite,
                                  color: Colors.red,
                                  size: 18,
                                ),
                              )
                            : InkWell(
                                onTap: () async =>
                                    await homecubit.setFavorite(product),
                                child: const Icon(
                                  Icons.favorite_border,
                                  color: Colors.white,
                                  size: 18,
                                ),
                              );
                      }

                      return InkWell(
                        onTap: () async => await homecubit.setFavorite(product),
                        child: product.isFavorite
                            ? Icon(Icons.favorite, color: Colors.red, size: 18)
                            : Icon(
                                Icons.favorite_border,
                                color: Colors.white,
                                size: 18,
                              ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),

        Text(
          product.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(
            context,
          ).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 4),

        Text(
          product.category,
          style: Theme.of(
            context,
          ).textTheme.bodySmall!.copyWith(color: Colors.grey),
        ),

        const SizedBox(height: 6),

        Text(
          "\$${product.price}",
          style: Theme.of(
            context,
          ).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
