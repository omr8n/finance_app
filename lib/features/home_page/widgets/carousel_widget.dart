import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/widgets/spacing_widgets.dart';
import 'card_item_widget.dart';

class CustomCarsouselWidget extends StatefulWidget {
  const CustomCarsouselWidget({super.key});

  @override
  State<CustomCarsouselWidget> createState() => _CustomCarsouselWidgetState();
}

class _CustomCarsouselWidgetState extends State<CustomCarsouselWidget> {
  int currentIndexPage = 0;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider.builder(
          itemCount: 3,
          options: CarouselOptions(
            height: 263.h,
            padEnds: false,
            animateToClosest: true,
            viewportFraction: 0.7,
            enlargeCenterPage: true,
            enlargeFactor: 0.2,
            onPageChanged: (index, reason) {
              setState(() {
                currentIndexPage = index;
              });
            },
          ),
          itemBuilder: (context, index, realIndex) => CardItemWidget(),
          //    items: [CardItemWidget(), CardItemWidget(), CardItemWidget()],
        ),
        const HeightSpace(16),
        DotsIndicator(
          dotsCount: 3,
          position: currentIndexPage.toDouble(),
          decorator: DotsDecorator(
            spacing: EdgeInsets.symmetric(horizontal: 4),
            color: Color(0xffE3E9ED),
            size: const Size.square(9.0),
            activeSize: const Size(18.0, 9.0),
            //activeColor: Colors.red,
            activeShape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5.0),
            ),
          ),
        ),
      ],
    );
  }
}
