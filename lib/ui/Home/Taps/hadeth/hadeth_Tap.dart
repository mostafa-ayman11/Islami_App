import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:untitled9/ui/Home/Taps/hadeth/hadeeth_Item.dart';

class HadethTap extends StatelessWidget {
  const HadethTap({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery
        .of(context)
        .size
        .width;
    var height = MediaQuery
        .of(context)
        .size
        .height;
    return Padding(
      padding: EdgeInsets.only(bottom: height * 0.034),
      child: CarouselSlider(
        options: CarouselOptions(
          height: height * 0.66,
          enlargeCenterPage: true,
        ),
        items: List.generate(50, (index) => index + 1).map((index) {
          return HadeethItem(index: index);
        }).toList(),
      ),
    );
  }
}
