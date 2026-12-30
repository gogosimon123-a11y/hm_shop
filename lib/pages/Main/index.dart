import 'package:get/get.dart';
import 'package:hm_shop/api/user.dart';
import 'package:hm_shop/pages/Cart/index.dart';
import 'package:hm_shop/pages/Category/index.dart';
import 'package:hm_shop/pages/Home/index.dart';
import 'package:hm_shop/pages/My/index.dart';
import 'package:hm_shop/stores/TokenManager.dart';
import 'package:hm_shop/stores/UserController.dart';
import 'package:material_ui/material_ui.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  //定义数据 根据数据进行渲染4个导航
  final List<Map<String, String>> _tabList= [
  {
    "icon": "lib/assets/home_normal.png",
    "active_icon": "lib/assets/home_active.png",
    "text": "Home"
  },
  {
    "icon": "lib/assets/category_normal.png",
    "active_icon": "lib/assets/category_active.png",
    "text": "Category"
  },
  {
    "icon": "lib/assets/cart_normal.png",
    "active_icon": "lib/assets/cart_active.png",
    "text": "Cart"
  },
  {
    "icon": "lib/assets/my_normal.png",
    "active_icon": "lib/assets/my_active.png",
    "text": "My"
  }
  ];

  int _currentIndex=0;

  List<BottomNavigationBarItem> _getTabBarWidget(){
    return List.generate(_tabList.length, (int index){
      return BottomNavigationBarItem(
        icon: Image.asset(
          _tabList[index]["icon"]!,
          width: 30,
          height: 30),
        activeIcon: Image.asset(
          _tabList[index]["active_icon"]!,
          width: 30,
          height: 30),
        label: _tabList[index]["text"],
      );
    });
  }

  List<Widget> _getChildren(){
    return[
      HomeView(),
      CategoryView(),
      CartView(),
      MineView()
      ];
  }

  @override
  void initState() {
    super.initState();
    //初始化用户
    _initUser();
    
  }

  final UserController _userController = Get.put(UserController());

  _initUser() async {
    await tokenManager.init();
    if(tokenManager.getToken().isNotEmpty){
      _userController.updateUserInfo(await getUserInfoAPI()) ;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child:IndexedStack(
          index: _currentIndex,
          children: _getChildren(),
      )
      ),
      bottomNavigationBar: BottomNavigationBar(
        showUnselectedLabels: true,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black,
        onTap: (int index){
          _currentIndex=index;
          setState(() {
            
          });
        },
        currentIndex: _currentIndex,
        items: _getTabBarWidget()),
    );
  }
}