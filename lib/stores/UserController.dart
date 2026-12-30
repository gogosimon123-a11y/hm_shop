import 'package:get/state_manager.dart';
import 'package:hm_shop/viewmodels/user.dart';

class UserController extends GetxController{
  var user = UserInfo.fromJSON({}).obs;
  updateUserInfo(UserInfo newUser){
    user.value=newUser;
  }
}