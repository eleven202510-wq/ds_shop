void main(List<String> args){
    //列表泛型或者Map
    List<String> list = []; //加<>和类型后就有了限制
    list.add("");
    // list.add(1);
    // list.add(false);
    // list.add([]);

    Map<String, int> map = {}; //加<>和类型后就有了限制
    map['a'] = 1;
    // map["b"] = false;

    getValue<String>("1");
}

//函数中的方法
int getValue<int> (int value){
  return value;
}