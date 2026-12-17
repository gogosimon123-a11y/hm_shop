import 'package:material_ui/material_ui.dart';

class HmCategory extends StatefulWidget {
  const HmCategory({super.key});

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
        itemCount: 10,
        itemBuilder: (BuildContext context, int index){
        return Container(
          alignment: Alignment.center,
          height: 100,
          width: 80,
          color: Colors.blue,
          child: Text("Category$index",style: TextStyle(color: Colors.white)),
          margin: EdgeInsets.symmetric(horizontal: 10),
        );
      }),
    );
  }
}