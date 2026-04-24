import 'package:dio/dio.dart';
import 'package:restaurant_app/core/network/api_error.dart';
import 'package:restaurant_app/core/network/api_exception.dart';
import 'package:restaurant_app/core/network/api_service.dart';
import 'package:restaurant_app/core/utilis/pref_helper.dart';
import 'package:restaurant_app/features/auth/data/user_model.dart';

class AuthRepo {
  ApiService apiService = ApiService();
  UserModel? _currentUser;
  bool isGuest = false;
  //login

  Future<UserModel?> login(String email, String password) async {
    try {
      final response = await apiService.post('/login', {
        'email': email,
        'password': password,
      });
      if (response is ApiError) {
        throw response;
      }
      if (response is Map<String, dynamic>) {
        final msg = response['message'];
        final Code = response['code'];
        final data = response['data'];
        if (Code != 200 || data == null) {
          throw ApiError(messages: msg);
        }
        final user = await UserModel.fromjson(response['data']);
        if (user.token != null) {
          await PrefHelper.saveToken(user.token!);
        }
        isGuest = false;
        _currentUser = user;
        return user;
      } else {
        throw ApiError(messages: 'Expected error from server');
      }
    } on DioError catch (e) {
      throw ApiException.handleError(e);
    } catch (e) {
      throw ApiError(messages: e.toString());
    }
  }

  //signup
  Future<UserModel?> signup(String name, String email, String password) async {
    try {
      final response = await apiService.post('/register', {
        'name': name,
        'email': email,
        'password': password,
      });

      if (response is ApiError) {
        throw response;
      }
      if (response is Map<String, dynamic>) {
        final msg = response['message'];
        final Coder = response['code'];
        final Code = int.tryParse(Coder);
        final data = response['data'];
        if (Code != 200 && Code != 201) {
          throw ApiError(messages: msg);
        }
        final user = await UserModel.fromjson(response['data']);
        if (user.token != null) {
          PrefHelper.saveToken(user.token!);
        }

        isGuest = false;
        _currentUser = user;
        return user;
      } else {
        throw ApiError(messages: 'Expected error from server');
      }
    } on DioError catch (e) {
      throw ApiException.handleError(e);
    } catch (e) {
      throw ApiError(messages: e.toString());
    }
  }

  // get profile data
  Future<UserModel?> getProfileData() async {
    try {
      final token = PrefHelper.getToken();
      if (token == null || token == 'guest') {
        return null;
      }
      final response = await apiService.get('/profile');

      final user = UserModel.fromjson(response['data']);

      _currentUser = user;
      return user;
    } on DioError catch (e) {
      throw ApiException.handleError(e);
    } catch (e) {
      throw ApiError(messages: e.toString());
    }
  }

  //update profile data

  Future<UserModel?> updateProfileData({
    required String name,
    required String email,
    required String address,
    String? visa,
    String? imagePath,
  }) async {
    try {
      final formData = FormData.fromMap({
        'name': name,
        'email': email,
        'address': address,
        if (visa != null && visa.isNotEmpty) 'Visa': visa,
        if (imagePath != null && imagePath.isNotEmpty)
          'image': await MultipartFile.fromFile(
            imagePath,
            filename: 'Profile.jpg',
          ),
      });
      final response = await apiService.post('/update-profile', formData);

      if (response is ApiError) {
        throw response;
      }
      if (response is Map<String, dynamic>) {
        final msg = response['message'];
        final Coder = response['code'];
        final code = int.tryParse(Coder);
        final data = response['data'];
        if (code != 200 && code != 201 || data == null) {
          throw ApiError(messages: msg);
        }
        final updateduser = UserModel.fromjson(data);
        _currentUser = updateduser;
        return updateduser;
      } else {
        throw ApiError(messages: 'Expected error from server');
      }
    } on DioError catch (e) {
      throw ApiException.handleError(e);
    } catch (e) {
      throw ApiError(messages: e.toString());
    }
  }

  //log out
  Future<void> logout() async {
    final response = await apiService.post('/logout', {});
    _currentUser = null;
    isGuest = true;

    PrefHelper.clearData();
  }

  //contnue guest
  Future<void> continueGuest() async {
    _currentUser = null;
    isGuest = true;
    await PrefHelper.saveToken('guest');
  }

  //auto login
  Future<UserModel?> autoLogin() async {
    final token = PrefHelper.getToken();
    if (token == null || token == 'guest') {
      _currentUser = null;
      isGuest = true;
    }
    isGuest = false;
    try {
      final user = await getProfileData();
      _currentUser = user;
      return user;
    } catch (e) {
      await PrefHelper.clearData();
      _currentUser = null;
      isGuest = true;
      return null;
    }
  }

  UserModel? get currentUser => _currentUser;
  bool get isLoggedin => !isGuest && _currentUser!=null;
}
