//封装一个api 目的是返回业务测要的数据结构
import 'package:ds_shop/constants/index.dart';
import 'package:ds_shop/utills/DioRequest.dart';
import 'package:ds_shop/viewmodels/home.dart';

Future<List<BannerItem>> getBannerListAPI () async {
  //返回请求
  return ((await dioRequest.get(HttpConstants.BANNER_LIST)) as List).map((
    item
  ) {
    return BannerItem.formJSON(item as Map<String, dynamic>);
  }).toList();
}

//获取分类列表
Future<List<CategoryItem>> getCategoryListAPI () async {
  //返回请求
  return ((await dioRequest.get(HttpConstants.CATEGORY_LIST)) as List).map((
    item
  ) {
    return CategoryItem.formJSON(item as Map<String, dynamic>);
  }).toList();
}