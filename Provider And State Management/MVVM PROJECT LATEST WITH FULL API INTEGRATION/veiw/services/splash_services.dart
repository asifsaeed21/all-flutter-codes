import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:mvvvm_project/model/user_model.dart';
import 'package:mvvvm_project/utils/routes/routes_name.dart';
import 'package:mvvvm_project/veiw_model/user_veiw_model.dart'; // Spelling corrected

class SplashServices {
  Future<UserModel> getUserData() => UserVeiwModel().getUser(); // Spelling corrected

  void checkAuthentication(BuildContext context) async {

    try {
      UserModel value = await getUserData();

      await Future.delayed(Duration(seconds: 3)); // Move this outside condition

      if (value.token == 'null' || value.token == '') {
        Navigator.pushNamed(context, RoutesNmae.login); // Spelling corrected
      } else {
        Navigator.pushNamed(context, RoutesNmae.home); // Spelling corrected
      }
    } catch (error) {
      if (kDebugMode) {
        print(error.toString());
      }
    }
  }
}
