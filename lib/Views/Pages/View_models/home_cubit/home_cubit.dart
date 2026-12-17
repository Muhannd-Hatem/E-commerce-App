import 'package:ecommerce_app/services/auth_services.dart';
import 'package:ecommerce_app/services/home_serveces.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ecommerce_app/models/home_carousel_item_model.dart';
import 'package:ecommerce_app/models/product_item_model.dart';
part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeCubitInitial()) {
    getHomeData();
  }

  final homeServices = HomeServecesImpl();
  final authServices = AuthServicesImpl();

  Future<void> getHomeData() async {
    emit(HomeLoading());
    try {
      final currentUser = await authServices.currentUser;
      final favoriteProducts = await homeServices.fetchFavoriteProducts(
        currentUser!.uid,
      );
      final products = await homeServices.fetchProducts();
      final carouselItems = await homeServices.fetchCarouselItems();

      final List<ProductItemModel> finalProducts = products.map((product) {
        final isFavorite = favoriteProducts.any(
          (item) => item.id == product.id,
        );

        return product.copyWith(isFavorite: isFavorite);
      }).toList();

      emit(HomeLoaded(carouselItems: carouselItems, products: products));
    } catch (e) {
      print("Error fetching home data: $e");
      emit(HomeError(e.toString()));
    }
  }

  Future<void> setFavorite(ProductItemModel product) async {
    emit(setFavoriteLoading(productId: product.id));
    try {
      final currentUser = await authServices.currentUser;
      final favoriteProducts = await homeServices.fetchFavoriteProducts(
        currentUser!.uid,
      );
      final isFavorite = favoriteProducts.any((item) => item.id == product.id);
      if (isFavorite) {
        await homeServices.removeFavoriteProduct(
          userId: currentUser.uid,
          productId: product.id,
        );
      } else {
        await homeServices.addFavoriteProduct(
          userId: currentUser.uid,
          product: product,
        );
      }
      emit(setFavoriteSuccess(isFavorite: !isFavorite, productId: product.id));
    } catch (e) {
      emit(setFavoriteError(e.toString()));
    }
  }
}
