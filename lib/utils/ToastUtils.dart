import 'package:material_ui/material_ui.dart';

class ToastUtils {
  static bool showLoading=false;
  static void showToast (BuildContext context, String? msg){
    if(ToastUtils.showLoading){
      return;
    }
    ToastUtils.showLoading=true;
    Future.delayed(Duration(seconds: 3),(){
      ToastUtils.showLoading=false;
    });
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      width: 180,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30)
      ),
      behavior: SnackBarBehavior.floating,
      duration: Duration(seconds: 3),
      content:Text(msg ?? "Load successful", 
        textAlign: TextAlign.center,)
    ));
  }
}