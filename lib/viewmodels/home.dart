class BannerItem {
  String id;
  String imgUrl;
  BannerItem({required this.id, required this.imgUrl});
  //扩展一个工厂函数 一般用factory来声明 一般用来创建实例对象
  factory BannerItem.formJSON(Map<String,dynamic>json){
    return BannerItem(
      id: json["id"]??"",
      imgUrl: json["imgUrl"]??"",
    );
  }
}

// {
//   "result": [
//     {
//       "id": "1181622001",
//       "name": "气质女装",
//       "picture": "https://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/meikou/c1/qznz.png",
//       "children": [
//         {
//           "id": "1191110001",
//           "name": "半裙",
//           "picture": "https://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/meikou/c2/qznz_bq.png?quality=95&imageView",
//           "children": null,
//           "goods": null
//         },
//         {
//           "id": "1191110002",
//           "name": "衬衫",
//           "picture": "https://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/meikou/c2/qznz_cs.png?quality=95&imageView",
//           "children": null,
//           "goods": null
//         },
//         {
//           "id": "1191110022",
//           "name": "T恤",
//           "picture": "https://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/meikou/c2/qznz_tx.png?quality=95&imageView",
//           "children": null,
//           "goods": null
//         },
//         {
//           "id": "1191110023",
//           "name": "针织衫",
//           "picture": "https://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/meikou/c2/qznz_zzs.png?quality=95&imageView",
//           "children": null,
//           "goods": null
//         },
//         {
//           "id": "1191110024",
//           "name": "夹克",
//           "picture": "https://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/meikou/c2/qznz_jk.png?quality=95&imageView",
//           "children": null,
//           "goods": null
//         },
//         {
//           "id": "1191110025",
//           "name": "卫衣",
//           "picture": "https://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/meikou/c2/qznz_wy.png?quality=95&imageView",
//           "children": null,
//           "goods": null
//         },
//         {
//           "id": "1191110028",
//           "name": "背心",
//           "picture": "https://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/meikou/c2/qznz_bx.png?quality=95&imageView",
//           "children": null,
//           "goods": null
//         }
//       ],
//       "goods": null
//     }
//   ]
// }
//根据json编写class对象和工厂函数
//分类列表
class CategoryItem {
  String id;
  String name;
  String picture;
  List<CategoryItem>? children;
  CategoryItem({
    required this.id,
    required this.name,
    required this.picture,
    this.children
  });
  factory CategoryItem.formJSON(Map<String,dynamic>json){
    return CategoryItem(
      id: json["id"]??"",
      name: json["name"]??"",
      picture: json["picture"]??"",
      children: json["children"]!=null?(json["children"] as List).map((e) => CategoryItem.formJSON(e)).toList():null,
    );
  }
}


//特惠推荐数据结构
class SpecialOfferData {
  final String id;
  final String title;
  final List<SpecialOfferSubType> subTypes;

  SpecialOfferData({
    required this.id,
    required this.title,
    required this.subTypes,
  });

  factory SpecialOfferData.formJSON(Map<String, dynamic> json) {
    return SpecialOfferData(
      id: json['id'] as String,
      title: json['title'] as String,
      subTypes: (json['subTypes'] as List<dynamic>)
          .map(
            (item) => SpecialOfferSubType.formJSON(
              item as Map<String, dynamic>,
            ),
          )
          .toList(),
    );
  }
}

class SpecialOfferSubType {
  final String id;
  final String title;
  final GoodsItems goodsItems;

  SpecialOfferSubType({
    required this.id,
    required this.title,
    required this.goodsItems,
  });

  factory SpecialOfferSubType.formJSON(Map<String, dynamic> json) {
    return SpecialOfferSubType(
      id: json['id'] as String,
      title: json['title'] as String,
      goodsItems: GoodsItems.formJSON(
        json['goodsItems'] as Map<String, dynamic>,
      ),
    );
  }
}

class GoodsItems {
  final int counts;
  final int pageSize;
  final int pages;
  final int page;
  final List<GoodsItem> items;

  GoodsItems({
    required this.counts,
    required this.pageSize,
    required this.pages,
    required this.page,
    required this.items,
  });

  factory GoodsItems.formJSON(Map<String, dynamic> json) {
    return GoodsItems(
      counts: json['counts'] as int,
      pageSize: json['pageSize'] as int,
      pages: json['pages'] as int,
      page: json['page'] as int,
      items: (json['items'] as List<dynamic>)
          .map((item) => GoodsItem.formJSON(item as Map<String, dynamic>))
          .toList(),
    );
  }
}

class GoodsItem {
  final String id;
  final String name;
  final String? desc;
  final String price;
  final String picture;
  final int orderNum;

  GoodsItem({
    required this.id,
    required this.name,
    required this.desc,
    required this.price,
    required this.picture,
    required this.orderNum,
  });

  factory GoodsItem.formJSON(Map<String, dynamic> json) {
    return GoodsItem(
      id: json['id'] as String,
      name: json['name'] as String,
      desc: json['desc'] as String?,
      price: json['price'] as String,
      picture: json['picture'] as String,
      orderNum: json['orderNum'] as int,
    );
  }
}

class GoodDetailItem extends GoodsItem {
  int payCount = 0;

  /// 商品详情项
  GoodDetailItem({
    required super.id,
    required super.name,
    required super.price,
    required super.picture,
    required super.orderNum,
    required this.payCount,
  }) : super(desc: "");

  // 转化方法
  factory GoodDetailItem.formJSON(Map<String, dynamic> json) {
    return GoodDetailItem(
      id: json["id"]?.toString() ?? "",
      name: json["name"]?.toString() ?? "",
      price: json["price"]?.toString() ?? "",
      picture: json["picture"]?.toString() ?? "",
      orderNum: int.tryParse(json["orderNum"]?.toString() ?? "0") ?? 0,
      payCount: int.tryParse(json["payCount"]?.toString() ?? "0") ?? 0,
    );
  }
}


class GoodsDetailsItems {
  final int counts;
  final int pageSize;
  final int pages;
  final int page;
  final List<GoodDetailItem> items;

  GoodsDetailsItems({
    required this.counts,
    required this.pageSize,
    required this.pages,
    required this.page,
    required this.items,
  });

  factory GoodsDetailsItems.formJSON(Map<String, dynamic> json) {
    return GoodsDetailsItems(
      counts: json['counts'] as int,
      pageSize: json['pageSize'] as int,
      pages: json['pages'] as int,
      page: json['page'] as int,
      items: (json['items'] as List<dynamic>)
          .map((item) => GoodDetailItem.formJSON(item as Map<String, dynamic>))
          .toList(),
    );
  }
}