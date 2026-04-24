import 'package:restaurant_app/core/network/api_error.dart';
import 'package:restaurant_app/core/network/api_service.dart';
import 'package:restaurant_app/features/checkout/data/checkout_model.dart';

class CheckoutRepo {
  ApiService apiService = ApiService();
  Future<RequestCheckoutModel?> saveOrder(
    RequestCheckoutModel checkoutData,
  ) async {
    try {
      final res = await apiService.post('/orders', checkoutData.tojson());
    } catch (e) {
      throw ApiError(messages: e.toString());
    }
  }

  //getorder
  Future<getCheckoutRequest?> getOrder() async {
    try {
      final res = await apiService.get('/orders');
      if (res is ApiError) {
        throw ApiError(messages: res.messages);
      }
      return getCheckoutRequest.fromjson(res);
    } catch (e) {
      throw ApiError(messages: e.toString());
    }
  }
}
