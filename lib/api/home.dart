//封装一个api 目的是返回业务侧要的数据结构
import 'package:hm_shop/constants/index.dart';
import 'package:hm_shop/utils/DioRequest.dart';
import 'package:hm_shop/viewmodels/home.dart';

Future<List<BannerItem>> getBannerListAPI () async {
  return ((await dioRequest.get(HttpConstants.BANNER_LIST)) as List).map((item){
  return BannerItem.formJSON(item as Map<String, dynamic>);
 }).toList();
}

//获取分类列表
Future<List<CategoryItem>> getCategoryListAPI () async {
  return ((await dioRequest.get(HttpConstants.CATEGORY_LIST)) as List).map((item){
  return CategoryItem.formJSON(item as Map<String, dynamic>);
 }).toList();
}

//获取特惠推荐列表
Future<SpecialOfferData> getSpecialOfferListAPI () async {
  return SpecialOfferData.formJSON(
    await dioRequest.get(HttpConstants.PRODUCT_LIST
    )
  );
}

// 热榜推荐
Future<SpecialOfferData> getInVogueListAPI() async {
  // 返回请求
  return SpecialOfferData.formJSON(
    await dioRequest.get(HttpConstants.IN_VOGUE_LIST),
  );
}

// 一站式推荐
Future<SpecialOfferData> getOneStopListAPI() async {
  // 返回请求
  return SpecialOfferData.formJSON(
    await dioRequest.get(HttpConstants.ONE_STOP_LIST),
  );
}

// 推荐列表
Future<List<GoodDetailItem>> getRecommendListAPI(
  Map<String, dynamic> params,
) async {
  // 返回请求
  return ((await dioRequest.get(
    HttpConstants.RECOMMEND_LIST,
    params: params,
  )) as List)
      .map((item) {
        return GoodDetailItem.formJSON(item as Map<String, dynamic>);
      })
      .toList();
}
