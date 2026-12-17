import 'package:ecommerce_app/models/add_to_cart_model.dart';
import 'package:ecommerce_app/models/product_item_model.dart';
import 'package:ecommerce_app/services/auth_services.dart';
import 'package:ecommerce_app/services/product_details_services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'product_details_state.dart';

class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  ProductDetailsCubit() : super(ProductDetailsInitial());

  ProductItemModel? selectedProduct;
  ProductSize? selectedSize;
  int quantity = 1;

  final productDetailsServices = ProductDetailsServicesImpl();
  final authService = AuthServicesImpl();

  // ---------------- Product Details ----------------

  Future<void> getProductDetails(String id) async {
    emit(ProductDetailsLoading());
    try {
      // تخزين المنتج في متغير الكلاس الأساسي
      selectedProduct = await productDetailsServices.fetchProductDetails(id);
      emit(ProductDetailsLoaded(product: selectedProduct!));
    } catch (e) {
      emit(ProductDetailsError(message: e.toString()));
    }
  }

  // ---------------- Size ----------------

  void selectSize(ProductSize size) {
    selectedSize = size;
    emit(SelectedSize(size: size));
  }

  // ---------------- Counter ----------------

  void incrementCounter(String productId) {
    quantity++;
    emit(QuantityCounterLoaded(value: quantity));
  }

  void decrementCounter(String productId) {
    if (quantity <= 1) {
      return;
    }
    quantity--;
    emit(QuantityCounterLoaded(value: quantity));
  }

  // ---------------- Add To Cart ----------------

  Future<void> addToCart(String productId) async {
    if (selectedSize == null) {
      emit(ProductDetailsError(message: 'Please select a size first'));
      return;
    }

    if (selectedProduct == null) {
      emit(ProductDetailsError(message: 'Product data is not available'));
      return;
    }

    emit(ProductAddingToCart());

    try {
      final currentUser = authService.currentUser;

      final cartItem = AddToCartModel(
        id: DateTime.now().toIso8601String(),
        product: selectedProduct!,
        quantity: quantity,
        size: selectedSize!.name,
      );

      // الإرسال لـ Firebase إذا كان المستخدم مسجلاً
      if (currentUser != null) {
        await productDetailsServices.addToCart(cartItem, currentUser.uid);
      }

      // الإضافة للقائمة الوهمية محلياً
      dummyCart.add(cartItem);

      debugPrint('ADDED: ${cartItem.product.id}');
      debugPrint('CART LENGTH: ${dummyCart.length}');

      emit(ProductAddedToCart(productId: productId));
    } catch (e) {
      emit(ProductAddedToCartError(message: e.toString()));
    }
  }

  //---------add favorite------------

  Future<void> setFavorite(ProductItemModel product) async {
    print('🔥 تم الضغط على زر المفضلة بنجاح!'); // حط دي هنا
    emit(setFavoriteLoading(productId: product.id));
    try {
      final currentUser = await authService.currentUser;
      final favoriteProducts = await productDetailsServices
          .fetchFavoriteProducts(currentUser!.uid);
      final isFavorite = favoriteProducts.any((item) => item.id == product.id);
      if (isFavorite) {
        await productDetailsServices.removeFavoriteProductDetails(
          userId: currentUser.uid,
          productId: product.id,
        );
      } else {
        await productDetailsServices.addFavoriteProductDetails(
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
