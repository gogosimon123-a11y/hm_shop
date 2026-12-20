import 'package:material_ui/material_ui.dart';

class ToastUtils {
  static void showToast (BuildContext context, String? msg){
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      width: 180,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30)
      ),
      behavior: SnackBarBehavior.floating,
      duration: Duration(seconds: 5),
      content:Text(msg ?? "Load successful", 
        textAlign: TextAlign.center,)
    ));
  }
}