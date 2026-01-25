class BannerItem {
  String id;
  String imgUrl;
  BannerItem({required this.id, required this.imgUrl});
  //扩展一个工厂函数 一般用factory来声明 一般用来创建实例对象
  factory BannerItem.formJSON(Map<String, dynamic> json) {
    //必须返回一个BannerItem对象
    return BannerItem(id: json["id"], imgUrl: json["imgUrl"] ?? "");
  }
}

//Map<String, dynamic>
//每一个轮播图的具体类型

//flutter必须强制转化 没有隐私转化


// {
//   "id": "1181622001",
//   "name": "气质女装",
//   "picture": "https://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/meikou/c1/qznz.png",
//   "children": [
//     {
//       "id": "1191110001",
//       "name": "半裙",
//       "picture": "https://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/meikou/c2/qznz.bq.png?quality=95&imageView",
//       "children": null,
//       "goods": null
//     },
//     {
//       "id": "1191110002",
//       "name": "衬衫",
//       "picture": "https://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/meikou/c2/qznz.cs.png?quality=95&imageView",
//       "children": null,
//       "goods": null
//     },
//     {
//       "id": "1191110022",
//       "name": "T恤",
//       "picture": "https://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/meikou/c2/qznz.ts.png?quality=95&imageView",
//       "children": null,
//       "goods": null
//     },
//     {
//       "id": "1191110023",
//       "name": "针织衫",
//       "picture": "https://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/meikou/c2/qznz.zzs.png?quality=95&imageView",
//       "children": null,
//       "goods": null
//     },
//     {
//       "id": "1191110024",
//       "name": "夹克",
//       "picture": "https://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/meikou/c2/qznz.jk.png?quality=95&imageView",
//       "children": null,
//       "goods": null
//     },
//     {
//       "id": "1191110025",
//       "name": "卫衣",
//       "picture": "https://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/meikou/c2/qznz.wy.png?quality=95&imageView",
//       "children": null,
//       "goods": null
//     },
//     {
//       "id": "1191110028",
//       "name": "背心",
//       "picture": "https://yjy-teach-oss.oss-cn-beijing.aliyuncs.com/meikou/c2/qznz.bx.png?quality=95&imageView",
//       "children": null,
//       "goods": null
//     }
//   ],
//   "goods": null
// }

//根据json编写class对象和工厂转化函数
class CategoryItem {
  String id;
  String name;
  String picture;
  List<CategoryItem>? children;
  List<GoodsItem>? goods;
  CategoryItem({required this.id, required this.name, required this.picture, this.children, this.goods});
  //扩展一个工厂函数 一般用factory来声明 一般用来创建实例对象
  factory CategoryItem.formJSON(Map<String, dynamic> json) {
    //必须返回一个CategoryItem对象
    return CategoryItem(
      id: json["id"], 
      name: json["name"], 
      picture: json["picture"] ?? "",
      children: json["children"] != null ? List<CategoryItem>.from(json["children"].map((e) => CategoryItem.formJSON(e))) : null,
      goods: json["goods"] != null ? List<GoodsItem>.from(json["goods"].map((e) => GoodsItem.formJSON(e))) : null
    );
  }
}

class GoodsItem {
  String id;
  String name;
  String picture;
  double price;
  GoodsItem({required this.id, required this.name, required this.picture, required this.price});
  //扩展一个工厂函数 一般用factory来声明 一般用来创建实例对象
  factory GoodsItem.formJSON(Map<String, dynamic> json) {
    //必须返回一个GoodsItem对象
    return GoodsItem(
      id: json["id"], 
      name: json["name"], 
      picture: json["picture"] ?? "",
      price: json["price"] ?? 0.0
    );
  }
}
