import 'package:dio/dio.dart';
import 'package:hungry_app/core/network/api_error.dart';
import 'package:hungry_app/core/network/api_exceptions.dart';
import 'package:hungry_app/core/network/api_services.dart';
import 'package:hungry_app/core/utils/pref_healper.dart';
import 'package:hungry_app/features/auth/data/user_model.dart';

class AuthRepo {
  ApiServices apiServices = ApiServices();
  bool isGust = false;
  UserModel? currentUser;

  //// LogIn

  // Future<UserModel?> login(String email, password) async {
  //   try {
  //     final response = await apiServices.post('/auth/login', {
  //       'email': email,
  //       'password': password,
  //     });
  //     if (response is! Map<String, dynamic>) {
  //       throw ApiError(message: 'Invalid API response');
  //     }

  //     final user = UserModel.fromJson(response);

  //     if (user.token != null) {
  //       await PrefHealper.saveToken(user.token!);
  //     }
  // isGust = false;
  //     _currentUser = user;
  //     await PrefHealper.saveUserId(user.id.toString());
  //     return user;
  //   } on DioException catch (e) {
  //     throw ApiExceptions.handelError(e);
  //   } on Exception catch (e) {
  //     throw ApiError(message: e.toString());
  //   }
  // }

  Future<bool> login(String email, password) async {
    try {
      final response = await apiServices.post('/auth/login', {
        'email': email,
        'password': password,
      });

      if (response is! Map<String, dynamic>) {
        throw ApiError(message: 'Invalid API response');
      }

      final accessToken = response['access_token'];

      if (accessToken == null) {
        throw ApiError(message: 'Access token not found');
      }
      isGust = false;
      // currentUser = accessToken;

      await PrefHealper.saveToken(accessToken.toString());

      return true;
    } on DioException catch (e) {
      throw ApiExceptions.handelError(e);
    } on ApiError {
      rethrow;
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }

  //// SignUp

  Future<UserModel?> signUp(
    String name,
    String email,
    String password,
    String image,
  ) async {
    try {
      final response = await apiServices.post('/users/', {
        'name': name,
        'email': email,
        'password': password,
        'avatar': image,
      });
      print('SIGNUP RESPONSE: $response');
      if (response is! Map<String, dynamic>) {
        throw ApiError(message: 'Invalid API response');
      }
      final user = UserModel.fromJson(response);
      if (user.token != null) {
        await PrefHealper.saveToken(user.token!);
      }
      isGust = false;
      currentUser = user;

      return user;
    } on DioException catch (e) {
      throw ApiExceptions.handelError(e);
    } on Exception catch (e) {
      throw ApiError(message: e.toString());
    }
  }
  //// Get Profile Data

  Future<UserModel?> getProfileData() async {
    try {
      final token = await PrefHealper.getToken();
      if (token == null || token.isEmpty || token == 'guest') {
        return null;
      }
      final response = await apiServices.get('/auth/profile');
      final user = UserModel.fromJson(response);
      return user;
    } on DioException catch (e) {
      throw ApiExceptions.handelError(e);
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }

  //// Update Profile Data

  Future<UserModel?> upadateProfileData(
    String name,
    String email,
    String imagePath,
  ) async {
    final userId = await PrefHealper.getUserId();
    print('USER ID: $userId');
    try {
      final response = await apiServices.put('/users/$userId', {
        'name': name,
        'email': email,
        if (imagePath != null && imagePath.isNotEmpty)
          'avatar': await MultipartFile.fromFile(
            imagePath,
            filename: 'profile.jpg',
          ),
      });

      final user = UserModel.fromJson(response);

      currentUser = user;
      print('UPDATE API RESPONSE: $response');
    } on DioException catch (e) {
      throw ApiExceptions.handelError(e);
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }

  ////LogOut

  Future<UserModel?> logOut() async {
    final response = await apiServices.post('/logout', {});
    if (response['data'] != null) {
      throw ApiError(message: 'LogOut');
    }
    await PrefHealper.clearToken();
   
    isGust = true;
    currentUser = null;
  }

  ////Auto LogIn
  Future<UserModel?> autoLogIn() async {
    final token = await PrefHealper.getToken();

    if (token == null || token.isEmpty || token == 'guest') {
      isGust = true;
      currentUser = null;
      return null;
    }

    isGust = false;

    try {
      final user = await getProfileData();

      currentUser = user;

      return user;
    } catch (e) {
      await PrefHealper.clearToken();
      isGust = true;
      currentUser = null;
      return null;
    }
  }

  ////Countino As A Guest

  Future<void> countinoAsAGuest() async {
    isGust = true;
    currentUser = null;
    await PrefHealper.saveToken('guest');
  }
}
