// ignore_for_file: use_key_in_widget_constructors, library_private_types_in_public_api

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class SliderWithIndicator extends StatefulWidget {
  @override
  _SliderWithIndicatorState createState() => _SliderWithIndicatorState();
}

class _SliderWithIndicatorState extends State<SliderWithIndicator> {
  int _current = 0;
  final CarouselController _controller = CarouselController();

  final List<Widget> carouselItems = [
    SizedBox(
      height: 230,
      // margin: const EdgeInsets.all(15.0),
      child: Stack(
        children: [
          Positioned(
            top: 20,
            right: 10,
            left: 10,
            child: Container(
              height: 180,
              width: double.infinity,
              decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 149, 134, 251),
                  borderRadius: BorderRadius.circular(30)),
            ),
          ),
          Positioned(
              top: -40,
              left: -30,
              child: Image.asset(
                'images/Ellipse.png',
                width: 150,
                height: 150,
              )),
          Positioned(
              top: -50,
              left: -40,
              child: Image.asset(
                'images/Ellipse.png',
                width: 130,
                height: 130,
              )),
          Positioned(
              top: -55,
              left: -50,
              child: Image.asset(
                'images/Ellipse.png',
                width: 110,
                height: 110,
              )),
          Positioned(
              right: 1,
              child: Image.asset(
                'images/removal.png',
                width: 160,
                height: 200,
              )),
          const Positioned(
              top: 65,
              left: 40,
              child: Text(
                "School Mentor",
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'inter',
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                ),
              )),
          const Positioned(
              top: 95,
              left: 40,
              child: SizedBox(
                width: 181,
                child: Text(
                  "Educational video Platform where you can get quality education contents",
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                    fontSize: 13,
                  ),
                  textAlign: TextAlign.left,
                ),
              )),
        ],
      ),
    ),
    SizedBox(
      height: 230,
      // margin: const EdgeInsets.all(15.0),
      child: Stack(
        children: [
          Positioned(
            top: 20,
            right: 10,
            left: 10,
            child: Container(
              height: 180,
              width: double.infinity,
              decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 149, 134, 251),
                  borderRadius: BorderRadius.circular(30)),
            ),
          ),
          Positioned(
              top: -40,
              left: -30,
              child: Image.asset(
                'images/Ellipse.png',
                width: 150,
                height: 150,
              )),
          Positioned(
              top: -50,
              left: -40,
              child: Image.asset(
                'images/Ellipse.png',
                width: 130,
                height: 130,
              )),
          Positioned(
              top: -55,
              left: -50,
              child: Image.asset(
                'images/Ellipse.png',
                width: 110,
                height: 110,
              )),
          Positioned(
              right: 1,
              child: Image.asset(
                'images/removal.png',
                width: 160,
                height: 200,
              )),
          const Positioned(
              top: 65,
              left: 40,
              child: Text(
                "School Mentor",
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'inter',
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                ),
              )),
          const Positioned(
              top: 95,
              left: 40,
              child: SizedBox(
                width: 181,
                child: Text(
                  "Educational video Platform where you can get quality education contents",
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                    fontSize: 13,
                  ),
                  textAlign: TextAlign.left,
                ),
              )),
        ],
      ),
    ),
    SizedBox(
      height: 230,
      // margin: const EdgeInsets.all(15.0),
      child: Stack(
        children: [
          Positioned(
            top: 20,
            right: 10,
            left: 10,
            child: Container(
              height: 180,
              width: double.infinity,
              decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 149, 134, 251),
                  borderRadius: BorderRadius.circular(30)),
            ),
          ),
          Positioned(
              top: -40,
              left: -30,
              child: Image.asset(
                'images/Ellipse.png',
                width: 150,
                height: 150,
              )),
          Positioned(
              top: -50,
              left: -40,
              child: Image.asset(
                'images/Ellipse.png',
                width: 130,
                height: 130,
              )),
          Positioned(
              top: -55,
              left: -50,
              child: Image.asset(
                'images/Ellipse.png',
                width: 110,
                height: 110,
              )),
          Positioned(
              right: 1,
              child: Image.asset(
                'images/removal.png',
                width: 160,
                height: 200,
              )),
          const Positioned(
              top: 65,
              left: 40,
              child: Text(
                "School Mentor",
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'inter',
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                ),
              )),
          const Positioned(
              top: 95,
              left: 40,
              child: SizedBox(
                width: 181,
                child: Text(
                  "Educational video Platform where you can get quality education contents",
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                    fontSize: 13,
                  ),
                  textAlign: TextAlign.left,
                ),
              )),
        ],
      ),
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider(
          items: carouselItems,
          options: CarouselOptions(
            height: 230.0,
            enlargeCenterPage: true,
            autoPlay: true,
            aspectRatio: 16 / 9,
            autoPlayCurve: Curves.fastOutSlowIn,
            enableInfiniteScroll: true,
            autoPlayAnimationDuration: const Duration(milliseconds: 800),
            viewportFraction: 1,
            onPageChanged: (index, reason) {
              setState(() {
                _current = index;
              });
            },
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            carouselItems.length,
            (index) {
              return GestureDetector(
                onTap: () => _controller.animateToPage(index),
                child: Container(
                  width: 34.0,
                  height: 4.0,
                  margin: const EdgeInsets.symmetric(
                    vertical: 0,
                    horizontal: 4.0,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(1),
                    color: _current == index
                        ? const Color.fromARGB(255, 78, 116, 249)
                        : const Color.fromARGB(255, 217, 217, 217),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
