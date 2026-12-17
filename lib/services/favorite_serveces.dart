import 'package:ecommerce_app/Views/Pages/utils/api_path.dart';
import 'package:ecommerce_app/models/product_item_model.dart';
import 'package:ecommerce_app/services/firestore_servises.dart';

abstract class FavoriteServices {
  Future<List<ProductItemModel>> fetchFavoriteProducts(String userId);
  Future<void> addFavoriteProduct({
    required String userId,
    required ProductItemModel product,
  });
  Future<void> removeFavoriteProduct({
    required String userId,
    required String productId,
  });
}

class FavoriteServicesImpl implements FavoriteServices {
  final firestoreServices = FirestoreServices.instance;

  @override
  Future<List<ProductItemModel>> fetchFavoriteProducts(String userId) async {
    final result = await firestoreServices.getCollection<ProductItemModel>(
      path: ApiPath.favoriteProducts(userId),
      builder: (data, documentId) => ProductItemModel.fromMap(data),
    );
    return result;
  }

  @override
  Future<void> addFavoriteProduct({
    required String userId,
    required ProductItemModel product,
  }) async => await firestoreServices.setData(
    path: ApiPath.favoriteProduct(userId, product.id),
    data: product.toMap(),
  );

  @override
  Future<void> removeFavoriteProduct({
    required String userId,
    required String productId,
  }) async => await firestoreServices.deleteData(
    path: ApiPath.favoriteProduct(userId, productId),
  );
}
