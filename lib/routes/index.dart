import 'package:hm_shop/pages/login/index.dart';
import 'package:hm_shop/pages/main/index.dart';
import 'package:material_ui/material_ui.dart';

//返回app根级组件
Widget getRootWidget() {
  return MaterialApp(
    initialRoute: "/",
    routes: getRootRoots(),
  );
}

//返回该app的路由配置
Map<String, Widget Function(BuildContext context)> getRootRoots() {
  return {
    "/": (context) => MainPage(),
    "/login": (context) => LoginPage(),
  };
}