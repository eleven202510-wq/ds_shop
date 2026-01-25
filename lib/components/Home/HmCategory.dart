import 'package:ds_shop/viewmodels/home.dart';
import 'package:flutter/material.dart';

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
    //return ListView();
    //返回一个横向滚动的组件
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child:SizedBox(
        height: 100,
        child: ListView.builder(
          scrollDirection: Axis.horizontal, //横向滚动
          itemCount: widget.categoryList.length, //列表项数量
          itemBuilder: (BuildContext context, int index) {
            //获取分类项
            final item = widget.categoryList[index];
            return Container(
              alignment: Alignment.center,
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 235, 235, 235),
                borderRadius: BorderRadius.circular(50),
              ),
              margin: EdgeInsets.symmetric(horizontal: 5),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.network(item.picture, width: 40, height: 40),
                  Text(item.name, style: TextStyle(color: Colors.black)),
                ]));
          })));
  }
}