import 'package:carousel_slider/carousel_slider.dart';
import 'package:hm_shop/viewmodels/home.dart';
import 'package:material_ui/material_ui.dart';

class HmSlider extends StatefulWidget {
  final List<BannerItem> bannerList;
  const HmSlider({super.key, required this.bannerList});

  @override
  State<HmSlider> createState() => _HmSliderState();
}

class _HmSliderState extends State<HmSlider> {

  Widget _getSlider (){
    final double screenWidth = MediaQuery.of(context).size.width;
    return CarouselSlider(items: List.generate(widget.bannerList.length, (int index){
      return Image.network(widget.bannerList[index].imgUrl,
      fit: BoxFit.cover,
      width: screenWidth,);
    }), options: CarouselOptions(
      viewportFraction: 1,
      autoPlay: true
    ));
  }
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        _getSlider()
      ],
    );
    // return Container(
    //   alignment: Alignment.center,
    //   height: 300,
    //   color: Colors.blue,
    //   child: Text("轮播图", style: TextStyle(color: Colors.white),),);
  }
}