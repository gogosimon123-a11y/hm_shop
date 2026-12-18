import 'package:hm_shop/viewmodels/home.dart';
import 'package:material_ui/material_ui.dart';

class HmCategory extends StatefulWidget {
  //分类列表
  final List<CategoryItem> categoryList;

  const HmCategory({super.key, required this.categoryList});

  @override
  State<HmCategory> createState() => _HmCategoryState();
}

class _HmCategoryState extends State<HmCategory> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: widget.categoryList.length,
        itemBuilder: (BuildContext context, int index){
        final category = widget.categoryList[index];
        return Container(
          alignment: Alignment.center,
          height: 100,
          width: 80,
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 231, 232, 234),
            borderRadius: BorderRadius.circular(40)
          ),
          margin: EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.network(
                category.picture, 
                width: 50, 
                height: 50,),
              SizedBox(height: 5,),
              Text(category.name, style: TextStyle(color: Colors.black),)
            ],
          ),
        );
      }),
    );
  }
}