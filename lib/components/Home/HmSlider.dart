import 'package:flutter/material.dart';

class HmSlider extends StatefulWidget {
  const HmSlider({super.key});

  @override
  State<HmSlider> createState() => _HmsliderState();
}

class _HmsliderState extends State<HmSlider> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: Container(
        height: 300,
        color: Colors.blue,
        alignment: Alignment.center,
        child: Text("轮播图", style: TextStyle(color: Colors.white, fontSize: 20))
      ));
  }
}