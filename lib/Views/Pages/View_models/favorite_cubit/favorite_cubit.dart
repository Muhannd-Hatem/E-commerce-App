import 'package:ecommerce_app/models/product_item_model.dart';
import 'package:ecommerce_app/services/favorite_serveces.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'favorite_state.dart';

class FavoriteCubit extends Cubit<FavoriteState> {
  final FavoriteServices favoriteServices;

  FavoriteCubit(this.favoriteServices) : super(FavoriteInitial());

  List<ProductItemModel> _favoriteProducts = [];

  String get _userId => FirebaseAuth.instance.currentUser!.uid;

  bool isFavorite(String productId) {
    return _favoriteProducts.any((item) => item.id == productId);
  }

  Future<void> getFavoriteProducts() async {
    emit(FavoriteLoading());
    try {
      _favoriteProducts = await favoriteServices.fetchFavoriteProducts(_userId);
      emit(FavoriteLoaded(List.from(_favoriteProducts)));
    } catch (e) {
      emit(FavoriteError(e.toString()));
    }
  }

  Future<void> toggleFavorite(ProductItemModel product) async {
    final alreadyFav = isFavorite(product.id);

    if (alreadyFav) {
      _favoriteProducts.removeWhere((item) => item.id == product.id);
    } else {
      _favoriteProducts.add(product);
    }
    emit(FavoriteLoaded(List.from(_favoriteProducts)));

    try {
      if (alreadyFav) {
        await favoriteServices.removeFavoriteProduct(
          userId: _userId,
          productId: product.id,
        );
      } else {
        await favoriteServices.addFavoriteProduct(
          userId: _userId,
          product: product,
        );
      }
    } catch (e) {
      await getFavoriteProducts();
      emit(FavoriteError(e.toString()));
    }
  }
}
