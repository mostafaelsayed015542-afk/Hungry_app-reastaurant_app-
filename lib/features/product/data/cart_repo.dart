import 'package:restaurant_app/core/network/api_error.dart';
import 'package:restaurant_app/core/network/api_service.dart';
import 'package:restaurant_app/features/product/data/cart_model.dart';

class CartRepo {
  ApiService apiService = ApiService();

  Future<CartModel?> addToCart(RequestModel cartData) async {
    try {
      final response = await apiService.post('/cart/add', cartData.tojson());
    } catch (e) {
      throw ApiError(messages: e.toString());
    }
  }

  //get cart
  Future<GetCartRequest?> getCart() async {
    try {
      final response = await apiService.get('/cart');
      if (response is ApiError) {
        throw ApiError(messages: response.messages);
      }
      return GetCartRequest.fromjson(response);
    } catch (e) {
      throw ApiError(messages: e.toString());
    }
  }

  //delete cart
  Future<void> removeCart(int id) async {
    try {
      final response = await apiService.delete('/cart/remove/$id', {});
      if (response['code']==200 && response['data']==null)  {
        throw ApiError(messages: response['message']);
      }
    } catch (e) {
      throw ApiError(messages: e.toString());
    }
  }
}
