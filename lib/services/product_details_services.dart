import 'package:ecommerce_app/Views/Pages/utils/api_path.dart';
import 'package:ecommerce_app/models/add_to_cart_model.dart';
import 'package:ecommerce_app/models/product_item_model.dart';
import 'package:ecommerce_app/services/firestore_servises.dart';

abstract class ProductDetailsServices {
  Future<ProductItemModel> fetchProductDetails(String productId);
  Future<void> addToCart(AddToCartModel cartItem, String userId);
  Future<List<ProductItemModel>> fetchFavoriteProducts(String userId);
  Future<void> addFavoriteProductDetails({
    required String userId,
    required ProductItemModel product,
  });
  Future<void> removeFavoriteProductDetails({
    required String userId,
    required String productId,
  });
}

class ProductDetailsServicesImpl implements ProductDetailsServices {
  final firestoreServices = FirestoreServices.instance;
  @override
  Future<ProductItemModel> fetchProductDetails(String productId) async {
    final reslut = await firestoreServices.getDocument<ProductItemModel>(
      path: ApiPath.product(productId),
      builder: (data, documentID) => ProductItemModel.fromMap(data),
    );
    return reslut;
  }

  @override
  Future<void> addToCart(AddToCartModel cartItem, String userId) async =>
      await firestoreServices.setData(
        path: ApiPath.cartItemId(userId, cartItem.id),
        data: cartItem.toMap(),
      );

  @override
  Future<List<ProductItemModel>> fetchFavoriteProducts(String userId) async {
    final result = await firestoreServices.getCollection<ProductItemModel>(
      path: ApiPath.favoriteProducts(userId),
      builder: (data, documentId) => ProductItemModel.fromMap(data),
    );
    return result;
  }

  @override
  Future<void> addFavoriteProductDetails({
    required String userId,
    required ProductItemModel product,
  }) async => await firestoreServices.setData(
    path: ApiPath.favoriteProduct(userId, product.id),
    data: product.toMap(),
  );

  @override
  Future<void> removeFavoriteProductDetails({
    required String userId,
    required String productId,
  }) async => await firestoreServices.deleteData(
    path: ApiPath.favoriteProduct(userId, productId),
  );



  
}
