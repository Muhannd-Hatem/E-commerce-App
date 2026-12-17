import 'package:ecommerce_app/Views/Pages/utils/api_path.dart';
import 'package:ecommerce_app/models/category_tab_model.dart';
import 'package:ecommerce_app/models/home_carousel_item_model.dart';
import 'package:ecommerce_app/models/product_item_model.dart';
import 'package:ecommerce_app/services/firestore_servises.dart';

abstract class HomeServeces {
  Future<List<ProductItemModel>> fetchProducts();
  Future<List<HomeCarouselItemModel>> fetchCarouselItems();
  Future<List<CategoryTabModel>> fetchCategries();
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

class HomeServecesImpl implements HomeServeces {
  final firestoreServices = FirestoreServices.instance;

  @override
  Future<List<ProductItemModel>> fetchProducts() async {
    final result = await firestoreServices.getCollection<ProductItemModel>(
      path: ApiPath.products(),
      builder: (data, documentId) => ProductItemModel.fromMap(data),
    );
    return result;
  }

  @override
  Future<List<HomeCarouselItemModel>> fetchCarouselItems() async {
    final result = await firestoreServices.getCollection<HomeCarouselItemModel>(
      path: ApiPath.announcements(),
      builder: (data, documentId) =>
          HomeCarouselItemModel.fromMap(data, documentId),
    );
    return result;
  }

  @override
  Future<List<CategoryTabModel>> fetchCategries() async {
    final result = await firestoreServices.getCollection<CategoryTabModel>(
      path: ApiPath.categories(),
      builder: (data, documentId) => CategoryTabModel.fromMap(data),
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

  @override
  Future<List<ProductItemModel>> fetchFavoriteProducts(String userId) async {
    final result = await firestoreServices.getCollection<ProductItemModel>(
      path: ApiPath.favoriteProducts(userId),
      builder: (data, documentId) => ProductItemModel.fromMap(data),
    );
    return result;
  }
}
