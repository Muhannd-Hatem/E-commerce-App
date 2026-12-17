import 'package:ecommerce_app/models/product_item_model.dart';

class AddToCartModel {
  final String id;
  final ProductItemModel product;
  final String size;
  final int quantity;

  AddToCartModel({
    required this.id,
    required this.product,
    required this.quantity,
    required this.size,
  });

  int get totalPrice => product.price * quantity;

  AddToCartModel copyWith({
    String? id,
    ProductItemModel? product,
    String? size,
    int? quantity,
  }) {
    return AddToCartModel(
      id: id ?? this.id,
      product: product ?? this.product,
      size: size ?? this.size,
      quantity: quantity ?? this.quantity,
    );
  }

  // لتحويل الكائن إلى Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'product': product.toMap(),
      'size': size,
      'quantity': quantity,
    };
  }

  // لإنشاء كائن من Map
  factory AddToCartModel.fromMap(Map<String, dynamic> map) {
    return AddToCartModel(
      id: map['id'] ?? '',
      product: ProductItemModel.fromMap(map['product']),
      size: map['size'] ?? '',
      quantity: map['quantity'] ?? 0,
    );
  }
}

List<AddToCartModel> dummyCart = [];
