import 'package:restaurant_app/core/network/api_service.dart';
import 'package:restaurant_app/features/home/data/product_model.dart';
import 'package:restaurant_app/features/home/data/topping_model.dart';


class ProductRepo {
  //get Products
  ApiService apiServices = ApiService();

  Future<List<ProductModel>>? getProduct() async {
    try {
  final response = await apiServices.get('/products');
  return (response['data'] as List)
      .map((product) => ProductModel.fromjson(product))
      .toList();
}  catch (e) {
  print(e.toString());
  return [];
}
  }

  //get topping

Future<List<ToppingModel>>? getTopping() async {
    try {
  final response = await apiServices.get('/toppings');
  return (response['data'] as List).map((product) => ToppingModel.fromjson(product))
      .toList();
}  catch (e) {
  print(e.toString());
  return [];
}
  }
  Future<List<ToppingModel>>? getOptions() async {
    try {
  final response = await apiServices.get('/side-options');
  return (response['data'] as List).map((product) => ToppingModel.fromjson(product))
      .toList();
}  catch (e) {
  print(e.toString());
  return [];
}
  }

}

