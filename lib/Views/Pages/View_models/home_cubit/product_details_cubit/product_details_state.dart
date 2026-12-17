part of 'product_details_cubit.dart';

sealed class ProductDetailsState {}

final class ProductDetailsInitial extends ProductDetailsState {}

final class ProductDetailsLoading extends ProductDetailsState {}

final class ProductDetailsLoaded extends ProductDetailsState {
  final ProductItemModel product;

  ProductDetailsLoaded({required this.product});
}

final class SelectedSize extends ProductDetailsState {
  final ProductSize size;

  SelectedSize({required this.size});
}

final class QuantityCounterLoaded extends ProductDetailsState {
  final int value;

  QuantityCounterLoaded({required this.value});
}

final class ProductAddingToCart extends ProductDetailsState {}

final class ProductAddedToCart extends ProductDetailsState {
  final String productId;

  ProductAddedToCart({required this.productId});
}

final class ProductAddedToCartError extends ProductDetailsState {
  final String message;

  ProductAddedToCartError({required this.message});
}

final class ProductDetailsError extends ProductDetailsState {
  final String message;

  ProductDetailsError({required this.message});
}
final class setFavoriteLoading extends ProductDetailsState {
  final String productId;

  setFavoriteLoading({required this.productId});
}

final class setFavoriteSuccess extends ProductDetailsState {
  final bool isFavorite;
  final String productId;

  setFavoriteSuccess({required this.isFavorite, required this.productId});
}

final class setFavoriteError extends ProductDetailsState {
  setFavoriteError(this.message);

  final String message;
}

class FavoriteUpdatedState extends ProductDetailsState { // أو HomeState حسب الكيوبت المشترك
  final String productId;
  final bool isFavorite;

  FavoriteUpdatedState({required this.productId, required this.isFavorite});
}