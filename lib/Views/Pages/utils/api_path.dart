class ApiPath {
  static String users(String userId) => 'users/$userId';
  static String cartItemId(String userId, String cartItemId) =>
      'users/$userId/cart/$cartItemId';
  static String favoriteProduct(String userId, String productId) =>
      'users/$userId/favorites/$productId';
  static String favoriteProducts(String userId) => 'users/$userId/favorites';
  static String products() => 'Products';
  static String announcements() => 'annauncements';
  static String categories() => 'category';
  static String product(String productId) => 'Products/$productId';
}
