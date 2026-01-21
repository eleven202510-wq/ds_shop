import 'package:ds_shop/components/Home/HmCategory.dart';
import 'package:ds_shop/components/Home/HmHot.dart';
import 'package:ds_shop/components/Home/HmMoreList.dart';
import 'package:ds_shop/components/Home/HmSlider.dart';
import 'package:ds_shop/components/Home/HmSuggestion.dart';
import 'package:flutter/material.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  //获取滚动容器的内容
  List<Widget> _getScrollChildren () {
    return[
      //包裹普通widget的sliver家族的组件
      SliverToBoxAdapter(child: HmSlider()), //轮播图组件
      //放置分类组件
      SliverToBoxAdapter(child: SizedBox(height: 10)), //间距
      //SliverGrid和SliverList只能纵向排列
      SliverToBoxAdapter(child: HmCategory()), //分类组件

      SliverToBoxAdapter(child: SizedBox(height: 10)), //间距

      SliverToBoxAdapter(child: HmSuggestion()), //推荐组件

      SliverToBoxAdapter(child: SizedBox(height: 10)), //间距

      SliverToBoxAdapter(child: 
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Flex( //爆款推荐组件
            direction: Axis.horizontal,
            children: [
              Expanded(child: HmHot()),
              SizedBox(width: 10), 
              Expanded(child: HmHot())
            ]))),
      
      SliverToBoxAdapter(child: SizedBox(height: 10)), //间距

      HmMoreList() //无限滚动列表
    ];
  }
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(slivers: _getScrollChildren()); //sliver家族的内容
  }
}