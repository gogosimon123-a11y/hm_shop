import 'package:hm_shop/api/home.dart';
import 'package:hm_shop/components/Home/HmCategory.dart';
import 'package:hm_shop/components/Home/HmHot.dart';
import 'package:hm_shop/components/Home/HmMoreList.dart';
import 'package:hm_shop/components/Home/HmSlider.dart';
import 'package:hm_shop/components/Home/HmSuggestion.dart';
import 'package:hm_shop/viewmodels/home.dart';
import 'package:material_ui/material_ui.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  //分类列表
  List<CategoryItem> _categoryList = [];

   List<BannerItem> _bannerList =[
    // BannerItem(id: "1", imgUrl: "https://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/meituan/1.jpg"),
    // BannerItem(id: "2", imgUrl: "https://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/meituan/2.png"),
    // BannerItem(id: "3", imgUrl: "https://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/meituan/3.jpg")
  ];

  //获取滚动容器的内容
  List<Widget> _getScrollChildern (){
    return [
      SliverToBoxAdapter(child: HmSlider(bannerList: _bannerList,)),
      SliverToBoxAdapter(child: SizedBox(height: 10)),
      SliverToBoxAdapter(child: HmCategory(categoryList: _categoryList)),
      SliverToBoxAdapter(child: SizedBox(height: 10)),
      SliverToBoxAdapter(child: HmSuggestion(specialOfferData: _specialOfferData)),
      SliverToBoxAdapter(child: SizedBox(height: 10)),
      SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Flex(
          direction: Axis.horizontal,
          children: [
            Expanded(
              child: HmHot(result: _inVogueResult, type: "hot"),
              ),
            SizedBox(width: 10),
            Expanded(
              child: HmHot(result: _oneStopResult, type: "step"),
              ),
        ],
        )
        )
        ),
      SliverToBoxAdapter(child: SizedBox(height: 10)),
      HmMoreList(recommendList: _recommendList), // 
    ];
  }
  //特惠推荐数据
  SpecialOfferData _specialOfferData = SpecialOfferData(
    id: "",
    title: "",
    subTypes: [],
  );

  // 热榜推荐
SpecialOfferData _inVogueResult = SpecialOfferData(
  id: "",
  title: "",
  subTypes: [],
);

// 推荐列表
List<GoodDetailItem> _recommendList = [];

//页码
int _page = 1;
bool _isLoading = false;
bool _hasMore = true;

// 获取推荐列表
void _getRecommendList() async {
  if(_isLoading || !_hasMore){
    return;
  }
  _isLoading=true;
  int requestLimit= _page*10;
  _recommendList = await getRecommendListAPI({"limit": requestLimit});
  _isLoading=false;
  setState(() {});
  if (_recommendList.length < requestLimit) {
    _hasMore=false;
    return;
  }
  _page++;
}

// 一站式推荐
SpecialOfferData _oneStopResult = SpecialOfferData(
  id: "",
  title: "",
  subTypes: [],
);

// 获取热榜推荐列表
void _getInVogueList() async {
  _inVogueResult = await getInVogueListAPI();
  setState(() {});
}

// 获取一站式推荐列表
void _getOneStopList() async {
  _oneStopResult = await getOneStopListAPI();
  setState(() {});
}


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _getBannerList();
    _getCategoryList();
    _getSpecialOfferList();
    _getInVogueList();
    _getOneStopList();
    _getRecommendList();
    _registerEvent();
  }

  //监听滚动到底部的事件
  void _registerEvent() {
    _controller.addListener((){
      if(_controller.position.pixels >=
      (_controller.position.maxScrollExtent-50)){
        _getRecommendList();
      }
    });
  }



  //获取特惠推荐数据
  void _getSpecialOfferList ()async{
    _specialOfferData = await getSpecialOfferListAPI();
    setState(() {});
  }


//获取轮播图列表
  void _getBannerList ()async{
   _bannerList = await getBannerListAPI();
   setState(() {});
  }
//获取分类列表
  void _getCategoryList ()async{
   _categoryList = await getCategoryListAPI();
   setState(() {});
  }

  final ScrollController _controller = ScrollController ();
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      controller: _controller,
      slivers: _getScrollChildern(),);
  }
}