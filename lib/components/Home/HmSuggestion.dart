import 'package:hm_shop/viewmodels/home.dart';
import 'package:material_ui/material_ui.dart';

class HmSuggestion extends StatefulWidget {
  //接收数据
  final SpecialOfferData specialOfferData;

  const HmSuggestion({super.key, required this.specialOfferData});

  @override
  State<HmSuggestion> createState() => _HmSuggestionState();
}

class _HmSuggestionState extends State<HmSuggestion> {
  //右侧
  List<GoodsItem> _getDisplayItems(){
    if (widget.specialOfferData.subTypes.isEmpty) return [];
   return widget.specialOfferData.subTypes.first.goodsItems.items
      .take(3)
      .toList();
  }

  //头部
  Widget _buildHeader (){
    return Row(children: [
      Text("特惠推荐", 
        style: TextStyle(
          color: const Color.fromARGB(255, 98, 62, 49),
          fontSize: 18,
          fontWeight: FontWeight.w700
        ),),
      SizedBox(width: 10),
      Text("精选省攻略",
        style: TextStyle(
          color: const Color.fromARGB(255, 100, 73, 63),
          fontSize: 12,
        ),)
    ],);
  }

  //左侧结构
  Widget _buildLeft (){
    return Container(
      width: 100,
      height: 140,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        image: DecorationImage(
          image: AssetImage("lib/assets/home_cmd_inner.png"),
          fit: BoxFit.cover)
      ),
    );
  }

  List <Widget> _getChildrenList(){
    List<GoodsItem> list=_getDisplayItems();
   return List.generate(list.length, (int index){
      return Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
            errorBuilder: (context, error, stackTrace) {
              return Image.asset("lib/assets/home_cmd_inner.png",
                width: 100,
                height: 140,
                fit: BoxFit.cover);
            },
            list[index].picture,
            width: 100,
            height: 140,
            fit: BoxFit.cover)
            ),
          SizedBox(height: 10),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Color.fromARGB(255, 240, 96, 12)
            ),
            child: Text("¥${list[index].price}",
              style: TextStyle(color: Colors.white),),
            )
        ],
      );
    });
  }


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: Container(
        padding: EdgeInsets.all(12),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.circular(13),
          image: DecorationImage(
            image: AssetImage("lib/assets/home_cmd_sm.png"),
            fit: BoxFit.fill)
        ),
        child: Column(
          children: [
            //顶部内容
            _buildHeader(),
            SizedBox(height: 10),
            //底部内容
            Row(
              children: [
                _buildLeft(),
                Expanded(
                  child:Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: _getChildrenList(),
                  ))
              ],
            )
          ],
        )
      )
    );
  }
}