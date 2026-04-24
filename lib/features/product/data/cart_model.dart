import 'package:restaurant_app/features/cart/widgets/cart_item.dart';

class CartModel {
  final int productid;
  final int quantity;
  final double spicy;
  final List<int> toppings;
  final List<int> sideOptions;
  CartModel({
    required this.productid,
    required this.quantity,
    required this.spicy,
    required this.toppings,
    required this.sideOptions,
  });

  Map<String, dynamic> tojson() => {
    'product_id': productid,
    'quantity': quantity,
    'spicy': spicy,
    'toppings': toppings,
    'side_options': sideOptions,
  };
}

class RequestModel {
  final List<CartModel> items;
  RequestModel({required this.items});
  Map<String, dynamic> tojson() => {
    'items': items.map((e) => e.tojson()).toList(),
  };
}

class GetCartRequest {
  final int code;
  final String message;
  final CartData cartData;
  GetCartRequest({
    required this.code,
    required this.message,
    required this.cartData,
  });
  factory GetCartRequest.fromjson(Map<String, dynamic> json) {
    return GetCartRequest(
      code: json['code'],
      message: json['message'],
      cartData: CartData.fromjson(json['data']),
    );
  }
}

class CartData {
  final int id;
  final String totalPrice;
  final List<CartItemModel> items;
  CartData({required this.id, required this.totalPrice, required this.items});
  factory CartData.fromjson(Map<String, dynamic> json) {
    return CartData(
      id: json['id'],
      totalPrice: json['total_price'],
      items: (json['items'] as List).map((e) => CartItemModel.fromjson(e)).toList(),
    );
  }
}

class CartItemModel {
  final int itemId;
  final int productId;
  final String name;
  final String image;
  final int quantity;
  final String price;
  final double spicy;

  CartItemModel({
    required this.itemId,
    required this.productId,
    required this.name,
    required this.image,
    required this.quantity,
    required this.price,
    required this.spicy,
  });

  factory CartItemModel.fromjson(Map<String, dynamic> json) {
    return CartItemModel(
      itemId: json['item_id'],
      productId: json['product_id'],
      name: json['name'],
      image: json['image'],
      quantity: json['quantity'],
      price: json['price'],
      spicy: double.tryParse(json['spicy'].toString())??0.0 ,
    );
  }
}
