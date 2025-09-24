import 'package:mvvvm_project/data/network/BaseApiServices.dart';
import 'package:mvvvm_project/data/network/NetworkApiServices.dart';
import 'package:mvvvm_project/res/app_url.dart';
class AuthRepository {
  final BaseApiServices _apiServices = NetworkApiService();

  Future<dynamic> LoginApi(dynamic data) async {
    try {
      final response = await _apiServices.getPostApiResponse(AppUrl.login, data);
      return response;
    } catch (e) {
      rethrow;
    }
  }
  Future<dynamic> SignupApi(dynamic data) async {
    try {
      final response = await _apiServices.getPostApiResponse(
          AppUrl.register,
          data
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }
}