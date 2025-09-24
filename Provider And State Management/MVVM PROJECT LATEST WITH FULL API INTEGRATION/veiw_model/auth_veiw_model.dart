import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:mvvvm_project/repositorires/auth_repo.dart';
import 'package:mvvvm_project/utils/routes/routes_name.dart';
import '../utils/utils.dart';

class AuthViewModel with ChangeNotifier {
  final _myrepo = AuthRepository();
  bool _loading = false;
  bool get loading => _loading;

  bool _signupLoading = false;
  bool get signuploading => _signupLoading;

  setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  setSignupLoading(bool value) {
    _signupLoading = value;
    notifyListeners();
  }

  Future<void> loginAPI(dynamic data, BuildContext context) async {
    setLoading(true);
    _myrepo.LoginApi(data).then((value) {
      setLoading(false);
      Utils.flushbaderrormessages('Login Successful!', context);
      Navigator.pushNamed(context, RoutesNmae.home);
      if (kDebugMode) {
        print(value.toString());
      }
    }).onError((error, stackTrace) {
      setLoading(false);
      Utils.flushbaderrormessages('Login failed. Please try again.', context);
      if (kDebugMode) {
        print(error.toString());
      }
    });
  }

  Future<void> SignupAPI(dynamic data, BuildContext context) async {
    setSignupLoading(true);
    _myrepo.SignupApi(data).then((value) {
      setLoading(false);
      Utils.flushbaderrormessages('SignUp Successful!', context);
      Navigator.pushNamed(context, RoutesNmae.home);
      if (kDebugMode) {
        print(value.toString());
      }
    }).onError((error, stackTrace) {
      setSignupLoading(false);
      Utils.flushbaderrormessages('SignUp failed. Please try again.', context);
      if (kDebugMode) {
        print(error.toString());
      }
    });
  }
}
