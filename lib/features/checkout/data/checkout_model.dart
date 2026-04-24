import 'dart:convert';

class CheckoutModel {
  final int productId;
  final int quantity;
  final double spicy;
  final List<int> toppings;
  final List<int> sideOptions;
  CheckoutModel({
    required this.productId,
    required this.quantity,
    required this.spicy,
    required this.toppings,
    required this.sideOptions,
  });
  Map<String, dynamic> tojson() => {
    'product_id': productId,
    'quantity': quantity,
    'spicy': spicy,
    'toppings': toppings,
    'side_options': sideOptions,
  };
}

class RequestCheckoutModel {
  final List<CheckoutModel> items;
  RequestCheckoutModel({required this.items});
  Map<String, dynamic> tojson() => {
    'items': items.map((e) => e.tojson()).toList(),
  };
}

class getCheckoutRequest {
  final int code;
  final String message;
  final List<CheckoutData> data;
  getCheckoutRequest({
    required this.code,
    required this.message,
    required this.data,
  });

  factory getCheckoutRequest.fromjson(Map<String, dynamic> json) {
    return getCheckoutRequest(
      code: json['code'],
      message: json['message'],
      data: (json['data'] as List).map((e)=> CheckoutData.fromjson(e)).toList(),
    );
  }
}

class CheckoutData {
  final int id;
  final String status;
  final String totalprice;
  final String createdat;
  final String productimage;
  CheckoutData({
    required this.id,
    required this.status,
    required this.totalprice,
    required this.createdat,
    required this.productimage,
  });
  factory CheckoutData.fromjson(Map<String, dynamic> json) {
    return CheckoutData(
      id: json['id'],
      status: json['status'],
      totalprice: json['total_price'],
      createdat: json['created_at'],
      productimage: json['product_image'],
    );
  }
}
