import 'package:ds_shop/pages/Cart/index.dart';
import 'package:ds_shop/pages/Category/index.dart';
import 'package:ds_shop/pages/Home/index.dart';
import 'package:ds_shop/pages/Mine/index.dart';
import 'package:flutter/material.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  //定义数据 根据数据进行渲染4个导航
  //一般应用程序的导航是固定的
  final List<Map<String, String>> _tabList = [
    {
    "icon": "lib/assets/主页白底normal.png", //正常显示的图标
    "active_icon": "lib/assets/主页黑底active.png", //激活状态下的图标
    "text": "首页"
  },
    {
    "icon": "lib/assets/分类白底normal.png", //正常显示的图标
    "active_icon": "lib/assets/分类黑底active.png", //激活状态下的图标
    "text": "分类"
  },
    {
    "icon": "lib/assets/购物车白底normal.png", //正常显示的图标
    "active_icon": "lib/assets/购物车黑底active.png", //激活状态下的图标
    "text": "购物车"
  },
    {
    "icon": "lib/assets/我的白底normal.png", //正常显示的图标
    "active_icon": "lib/assets/我的黑底active.png", //激活状态下的图标
    "text": "我的"
  }
  ];

  int _currentIndex = 0; //激活索引

//返回底部渲染的4个分类
  List<BottomNavigationBarItem> _getTabBarWidget () {
    return List.generate(_tabList.length, (int index) {
      return BottomNavigationBarItem(
        icon: Image.asset( //正常显示的图标
          _tabList[index]["icon"]!, 
          width: 20, 
          height: 20
        ),
        activeIcon: Image.asset( //激活状态下的图标
          _tabList[index]["active_icon"]!, 
          width: 20, 
          height: 20
        ),
        label: _tabList[index]["text"]
      );
    });
  }

  List<Widget> _getChildren () {
    return [HomeView(), CategoryView(), CartView(), MineView()];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //SafeArea-避开安全区组件
      body: SafeArea(child: IndexedStack(
        index: _currentIndex,
        children: _getChildren(), //放置几个组件
      )),
      bottomNavigationBar: BottomNavigationBar(
        showUnselectedLabels: true,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        onTap: (int index) {
          //index就是当前点击的索引
          _currentIndex = index;
          setState(() {});
        },
        currentIndex: _currentIndex,
        items: _getTabBarWidget()),
      );
  }
}